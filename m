From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: init at 1.0.4
Date: Mon, 07 Sep 2026 17:49:18 +0000
Message-ID: <560966.patch.341dd100a455@nixpkgs.nixlore.dev>
In-Reply-To: <560966@nixpkgs.nixlore.dev>
References: <560966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560966/commits/341dd100a45500542ba6c61c5f2d0f24d5565ea4
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 76 +++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/tg/tgrep/package.nix

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
new file mode 100644
index 000000000000..c6db259e18aa
--- /dev/null
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tgrep";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "tgrep";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t+gtDMpoxuRN2K6xeztNcOJMuc4eGnF8H3sacN21UF4=";
+  };
+
+  cargoHash = "sha256-Vtqx76DHnsP6gexjTPj0hfCGHnS5yQ5xM+7RbgwrzAA=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "tgrep-cli"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "tgrep-cli"
+  ];
+  cargoInstallFlags = [
+    "--path"
+    "tgrep-cli"
+  ];
+
+  # Most integration tests spawn `tgrep serve` and talk to it over 127.0.0.1 TCP, and the watcher tests rely on FSEvents; neither is available in the darwin sandbox.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [ git ];
+  # test expects stdout to not be a tty, but the nix sandbox attaches a pty
+  checkFlags = [
+    "--skip"
+    "search::tests::stats_requests_match_detail_so_spans_are_available_to_count"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    PATH="$out/bin:$PATH"
+    mkdir -p "$TMPDIR/tgrep-install-check"
+    pushd "$TMPDIR/tgrep-install-check"
+    echo "the quick brown fox jumps over the lazy dog" > ./file.txt
+    tgrep index .
+    tgrep --color never "brown f.x" . | grep "the quick brown fox jumps over the lazy dog"
+    popd
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Trigram-indexed grep with a client/server architecture for fast regex search in large codebases";
+    homepage = "https://github.com/microsoft/tgrep";
+    changelog = "https://github.com/microsoft/tgrep/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "tgrep";
+  };
+})
