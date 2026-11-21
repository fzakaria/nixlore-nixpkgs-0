From: "Giovanni d'Amelio" <gio@damelio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] little_boxes: add updateScript
Date: Sat, 21 Nov 2026 01:35:02 +0000
Message-ID: <591121.patch.08717211d89e@nixpkgs.nixlore.dev>
In-Reply-To: <591121@nixpkgs.nixlore.dev>
References: <591121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591121/commits/08717211d89e872f68943b8d8dc42ea76db065ca
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/little_boxes/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
index a31f46d20775..d3cfd6f718a1 100644
--- a/pkgs/by-name/li/little_boxes/package.nix
+++ b/pkgs/by-name/li/little_boxes/package.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  nix-update-script,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "little_boxes";
   version = "1.12.1";
@@ -36,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Add boxes are input text";
     longDescription = ''
