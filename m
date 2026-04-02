From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedr: 0.5.0 -> 0.7.0
Date: Thu, 02 Apr 2026 08:42:23 +0000
Message-ID: <505952.patch.31cd0fc879f4@nixpkgs.nixlore.dev>
In-Reply-To: <505952@nixpkgs.nixlore.dev>
References: <505952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505952/commits/31cd0fc879f4594374c024d8c0208adef45512e6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedr/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feedr/package.nix b/pkgs/by-name/fe/feedr/package.nix
index 902e3934315c..9cbb36278125 100644
--- a/pkgs/by-name/fe/feedr/package.nix
+++ b/pkgs/by-name/fe/feedr/package.nix
@@ -6,20 +6,22 @@
   pkg-config,
   openssl,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "feedr";
-  version = "0.5.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "bahdotsh";
     repo = "feedr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-owdJDY61170g28Ujnwzt/8dZ+uyPHlM0iXRyfOL9gls=";
+    hash = "sha256-5s4QgkUX27WNrTyzyYDQjf4VjKD0Kdkicjf7hlO9OKE=";
   };
 
-  cargoHash = "sha256-gl6kiDNvRzn5ZG6syuZ9Y8EgwcHpr+5lVEmn3mI5qSw=";
+  cargoHash = "sha256-3xSvqj2kW0lOFUzkAbBJThJx6u7f1tSk1qgFdm2tVfg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -42,7 +44,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/bahdotsh/feedr/releases/tag/${finalAttrs.src.tag}";
