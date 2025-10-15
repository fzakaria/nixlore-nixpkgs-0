From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] refine commit
Date: Wed, 15 Oct 2025 13:18:53 +0000
Message-ID: <452256.patch.b6f75acb32aa@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/b6f75acb32aa1125a443c2d19606c44898278e13
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
index d660a58e0cbc..db1a7a8fb7fb 100644
--- a/pkgs/by-name/sg/sglauncher/package.nix
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -1,11 +1,15 @@
-{ stdenv, fetchgit, }:
+{ stdenv, fetchFromGitea, }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sglauncher";
-  version = "1.0";
-  src = fetchgit {
-    url = "https://codeberg.org/ItsZariep/SGLauncher";
-    hash = "sha256-NEAEqH4r7GG8f41ysbmGEyiWPYrc792rTlmMBp2csmw=";
+  version = "1.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ItsZariep";
+    repo = "SGLauncher";
+    rev = finalAttrs.version;
+    hash = "sha256-zIhutvtNA0UJ8+nMWv2t6hMpO9wkYI2sjSNT78ggn58=";
   };
 
   nativeBuildInputs = [ pkgs.pkg-config ];
@@ -22,6 +26,9 @@ stdenv.mkDerivation {
 
   meta = with pkgs.lib; {
     description = "Simple GTK Launcher";
+    homepage = "https://codeberg.org/ItsZariep/SGLauncher";
     license = licenses.gpl3Only;
-  };
+    maintainers = with lib.maintainers; [ reylak ];
+    mainProgram = "sglauncher";
+  })
 }
