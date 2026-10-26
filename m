From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harbor-cad: init at 0.1.0
Date: Mon, 26 Oct 2026 15:40:17 +0000
Message-ID: <579281.patch.6194cf95e6f4@nixpkgs.nixlore.dev>
In-Reply-To: <579281@nixpkgs.nixlore.dev>
References: <579281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579281/commits/6194cf95e6f4925968df1bef1047cd757817636a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/harbor-cad/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ha/harbor-cad/package.nix

diff --git a/pkgs/by-name/ha/harbor-cad/package.nix b/pkgs/by-name/ha/harbor-cad/package.nix
new file mode 100644
index 000000000000..040a5625ffe2
--- /dev/null
+++ b/pkgs/by-name/ha/harbor-cad/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  runCommand,
+  jq,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "harbor-cad";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "caniko";
+    repo = "harbor-cad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AFwcD4AYHKkEx6VMiqB8nUG8IalANm3y+NMQ9XK8KzA=";
+  };
+
+  cargoHash = lib.fakeHash;
+
+  postInstall = ''
+    install -Dm444 profiles/ci.json -t $out/share/harbor-cad/profiles
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    # The CI profile runs the CPU analytical reference in the foreground, without systemd.
+    tests.ci-reference =
+      runCommand "harbor-cad-ci-reference"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            jq
+          ];
+          profile = "${finalAttrs.finalPackage}/share/harbor-cad/profiles/ci.json";
+        }
+        ''
+          harbor-cad doctor | jq -e .build_provenance > /dev/null
+          harbor-cad schema | jq -e .ExecutionPlan > /dev/null
+          state=$TMPDIR/state
+          harbor-cad worker --state "$state" --profile "$profile" &
+          worker=$!
+          trap 'kill $worker' EXIT
+          for _ in $(seq 100); do [ -S "$state/worker.sock" ] && break; sleep 0.1; done
+          harbor-cad case init > case.json
+          harbor-cad case plan case.json > planned.json
+          jq .plan planned.json > plan.json
+          id=$(harbor-cad --socket "$state/worker.sock" job submit plan.json \
+            --approve "$(jq -r .approval_digest planned.json)" --idempotency-key reference \
+            | jq -r .data.id)
+          for _ in $(seq 600); do
+            status=$(harbor-cad --socket "$state/worker.sock" job status "$id" | jq -r .data.state)
+            case $status in succeeded | failed | cancelled) break ;; esac
+            sleep 0.1
+          done
+          [ "$status" = succeeded ]
+          harbor-cad --socket "$state/worker.sock" results describe "$id" > $out
+        '';
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Local scientific CAD job worker with explicit qualification gates";
+    homepage = "https://github.com/caniko/harbor-cad";
+    changelog = "https://github.com/caniko/harbor-cad/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "harbor-cad";
+    platforms = lib.platforms.linux;
+  };
+})
