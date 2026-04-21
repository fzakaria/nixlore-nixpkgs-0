From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-wakatime-ls: init at 0.1.10
Date: Tue, 21 Apr 2026 14:15:36 +0000
Message-ID: <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
In-Reply-To: <512098@nixpkgs.nixlore.dev>
References: <512098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512098/commits/c0993dedbbd35cef78122fbbbdfa50596260d873
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-wakatime-ls/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ze/zed-wakatime-ls/package.nix

diff --git a/pkgs/by-name/ze/zed-wakatime-ls/package.nix b/pkgs/by-name/ze/zed-wakatime-ls/package.nix
new file mode 100644
index 000000000000..b0f77399e259
--- /dev/null
+++ b/pkgs/by-name/ze/zed-wakatime-ls/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zed-wakatime-ls";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "wakatime";
+    repo = "zed-wakatime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jmm+eRHMNBkc6ZzadvkWrfsb+bwEBNM0fnXU4dJ0NgE=";
+  };
+
+  buildAndTestSubdir = "wakatime-ls";
+
+  cargoHash = "sha256-x2axmHinxYZ2VEddeCTqMJd8ok0KgAVdUhbWaOdRA30=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "WakaTime language server for Zed";
+    longDescription = ''
+      Usage: Add "zed-wakatime-ls" to programs.zed-editor.extraPackages in home-manager or globally
+      in home.packages or environment.systemPackages to allow the Zed WakaTime extension to find and
+      run the language server.
+    '';
+    homepage = "https://github.com/wakatime/zed-wakatime";
+    changelog = "https://github.com/wakatime/zed-wakatime/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ krishnans2006 ];
+    mainProgram = "wakatime-ls";
+  };
+})
