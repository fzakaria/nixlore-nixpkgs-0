From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncomment: init at 2.11.0
Date: Sat, 28 Feb 2026 03:07:00 +0000
Message-ID: <495069.patch.56da524a5dca@nixpkgs.nixlore.dev>
In-Reply-To: <495069@nixpkgs.nixlore.dev>
References: <495069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495069/commits/56da524a5dcaf954f9dab7ddc5f65f6a41ca8b06
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncomment/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/un/uncomment/package.nix

diff --git a/pkgs/by-name/un/uncomment/package.nix b/pkgs/by-name/un/uncomment/package.nix
new file mode 100644
index 000000000000..57112379a8c6
--- /dev/null
+++ b/pkgs/by-name/un/uncomment/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  libiconv,
+  stdenv,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uncomment";
+  version = "2.11.0";
+
+  src = fetchFromGitHub {
+    owner = "Goldziher";
+    repo = "uncomment";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HtMH5h/1eZ6dkpjXFswyT52JlQu3cw+gRuv2u5nJvk4=";
+  };
+
+  cargoHash = "sha256-eCwIHrLcWWdRFCndP4aRfgeEF0sC62uhdJCTg+KgUt8=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "uncomment"
+  ];
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+  ];
+
+  checkFlags = [
+    "--skip=grammar::loader::tests::test_is_compiled_cached"
+    "--skip=grammar::loader::tests::test_is_grammar_cached"
+    "--skip=grammar::loader::tests::test_git_loader_creation"
+    "--skip=grammar::loader::tests::test_platform_library_extension"
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Blazingly fast CLI to remove comments from code using tree-sitter grammars";
+    homepage = "https://github.com/Goldziher/uncomment";
+    changelog = "https://github.com/Goldziher/uncomment/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ZZBaron ];
+    mainProgram = "uncomment";
+    platforms = lib.platforms.all;
+  };
+})
