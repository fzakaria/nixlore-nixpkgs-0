From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harbor-cad, harbor-cad-mcp: init at 0.1.1
Date: Sat, 31 Oct 2026 08:23:38 +0000
Message-ID: <581300.patch.1159b4a051fe@nixpkgs.nixlore.dev>
In-Reply-To: <581300@nixpkgs.nixlore.dev>
References: <581300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581300/commits/1159b4a051fe24ce2bfa73b0f60ae8979995c6f3
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ha/harbor-cad-mcp/package.nix | 42 ++++++++++++
 pkgs/by-name/ha/harbor-cad/package.nix     | 75 ++++++++++++++++++++++
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/ha/harbor-cad-mcp/package.nix
 create mode 100644 pkgs/by-name/ha/harbor-cad/package.nix

diff --git a/pkgs/by-name/ha/harbor-cad-mcp/package.nix b/pkgs/by-name/ha/harbor-cad-mcp/package.nix
new file mode 100644
index 000000000000..3eac93f1d760
--- /dev/null
+++ b/pkgs/by-name/ha/harbor-cad-mcp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  harbor-cad,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "harbor-cad-mcp";
+  inherit (harbor-cad) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    jsonschema
+    mcp
+  ];
+
+  # runs the stdio server against a foreground CI-profile worker
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  preCheck = ''
+    export HARBOR_CAD_TEST_BINARY=${lib.getExe harbor-cad}
+    export HARBOR_CAD_MCP_TEST_BINARY=$out/bin/harbor-cad-mcp
+  '';
+
+  enabledTestPaths = [ "tests/test_protocol.py" ];
+
+  pythonImportsCheck = [ "harbor_cad_mcp.server" ];
+
+  meta = {
+    description = "Narrow MCP profiles for the local harbor-cad Rust worker";
+    homepage = "https://github.com/caniko/harbor-cad";
+    changelog = "https://github.com/caniko/harbor-cad/blob/v${finalAttrs.version}/python/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "harbor-cad-mcp";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ha/harbor-cad/package.nix b/pkgs/by-name/ha/harbor-cad/package.nix
new file mode 100644
index 000000000000..6acdf7334226
--- /dev/null
+++ b/pkgs/by-name/ha/harbor-cad/package.nix
@@ -0,0 +1,75 @@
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
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "caniko";
+    repo = "harbor-cad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pkEgx/YWINWql5/EakDSt/QCLDDSVrCY7ihp5WHM3ss=";
+  };
+
+  cargoHash = "sha256-IQ78RLc9EuC29ZjKjexvWD2RABlYXejgRcLviInJXuY=";
+
+  postInstall = ''
+    install -Dm444 profiles/ci.json -t $out/share/harbor-cad/profiles
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    # Submits, polls and describes the CPU reference job on a foreground CI-profile worker.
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
