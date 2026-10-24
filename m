From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootc: enable structuredAttrs
Date: Sat, 24 Oct 2026 18:53:33 +0000
Message-ID: <578430.patch.b979a42605e2@nixpkgs.nixlore.dev>
In-Reply-To: <578430@nixpkgs.nixlore.dev>
References: <578430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578430/commits/b979a42605e2b8b76a3bedf169ebc4f760343a61
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootc/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bootc/package.nix b/pkgs/by-name/bo/bootc/package.nix
index 043df929698b..8a0439706052 100644
--- a/pkgs/by-name/bo/bootc/package.nix
+++ b/pkgs/by-name/bo/bootc/package.nix
@@ -16,6 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootc";
   version = "1.6.0";
 
+  __structuredAttrs = true;
+
   cargoHash = "sha256-KGwXQ6+/w3uHuPqSADsqJSip+SMdC104dfW7tNxGwnc=";
   doInstallCheck = true;
 
@@ -56,7 +58,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_tar_write_tar_layer"
   ];
 
-  cargoBuildFlags = [ "-p bootc" ];
+  cargoBuildFlags = [
+    "-p"
+    "bootc"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
