From: "masked" <37945842+maskeddd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau-lsp-proxy: init at 0.1.0
Date: Fri, 16 Jan 2026 16:38:42 +0000
Message-ID: <480747.patch.9681276dffdc@nixpkgs.nixlore.dev>
In-Reply-To: <480747@nixpkgs.nixlore.dev>
References: <480747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480747/commits/9681276dffdc183bb93e57bef9adb292048618f2
X-GitHub-Login: maskeddd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau-lsp-proxy/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/lu/luau-lsp-proxy/package.nix

diff --git a/pkgs/by-name/lu/luau-lsp-proxy/package.nix b/pkgs/by-name/lu/luau-lsp-proxy/package.nix
new file mode 100644
index 000000000000..7097a421d797
--- /dev/null
+++ b/pkgs/by-name/lu/luau-lsp-proxy/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "luau-lsp-proxy";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "4teapo";
+    repo = "luau-lsp-proxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rbmFmJWlfYaQOKlzuwzk1Nd9cZwNGHtMUBwdRJbeWTM=";
+  };
+
+  cargoHash = "sha256-JchsOuABDgktisNySJgfkUtBC/7PM8WKI9E/LFP25n8=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doCheck = false;
+
+  meta = {
+    description = "Luau-lsp proxy that communicates with the companion plugin";
+    homepage = "https://github.com/4teapo/luau-lsp-proxy";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    mainProgram = "luau-lsp-proxy";
+  };
+})
