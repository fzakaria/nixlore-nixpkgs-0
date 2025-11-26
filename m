From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editorconfig-checker: 3.5.0 -> 3.6.0
Date: Wed, 26 Nov 2025 07:48:23 +0000
Message-ID: <465177.patch.e612ef2f174a@nixpkgs.nixlore.dev>
In-Reply-To: <465177@nixpkgs.nixlore.dev>
References: <465177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465177/commits/e612ef2f174a7072a45eb8361d79c5be77686919
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/editorconfig-checker/editorconfig-checker/releases/tag/v3.6.0

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../ed/editorconfig-checker/package.nix       | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ed/editorconfig-checker/package.nix b/pkgs/by-name/ed/editorconfig-checker/package.nix
index bc5f26325a3d..bb1e5400dc1b 100644
--- a/pkgs/by-name/ed/editorconfig-checker/package.nix
+++ b/pkgs/by-name/ed/editorconfig-checker/package.nix
@@ -7,24 +7,25 @@
   editorconfig-checker,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "editorconfig-checker";
-  version = "3.5.0";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "editorconfig-checker";
     repo = "editorconfig-checker";
-    rev = "v${version}";
-    hash = "sha256-wU9LGkhY/MWCK5kvKxU1JvPnP2esiS/4E19n6GnWLfQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HQYZXwxysGpbNDAzgAruzBtSlPxfwrLuzirkZSV2Xhs=";
   };
 
-  vendorHash = "sha256-qOIwhi2btNcqfyrg0Z2ZvmM5+FE9lMrpP7l4SRzKkXg=";
+  vendorHash = "sha256-zlARI7bKf+4bdgCha9AlDZyTRbrOHtmvHeExJWhB85I=";
 
+  # Tests run on source and don't expect vendor dir.
   doCheck = false;
 
   nativeBuildInputs = [ installShellFiles ];
 
-  ldflags = [ "-X main.version=${version}" ];
+  ldflags = [ "-X main.version=${finalAttrs.version}" ];
 
   postInstall = ''
     installManPage docs/editorconfig-checker.1
@@ -34,15 +35,15 @@ buildGoModule rec {
     package = editorconfig-checker;
   };
 
-  meta = with lib; {
-    changelog = "https://github.com/editorconfig-checker/editorconfig-checker/releases/tag/${src.rev}";
+  meta = {
+    changelog = "https://github.com/editorconfig-checker/editorconfig-checker/releases/tag/${finalAttrs.src.tag}";
     description = "Tool to verify that your files are in harmony with your .editorconfig";
     mainProgram = "editorconfig-checker";
     homepage = "https://editorconfig-checker.github.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       uri-canva
       zowoq
     ];
   };
-}
+})
