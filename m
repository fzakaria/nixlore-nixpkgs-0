From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ranger: 1.9.{3 - > 4}-unstable-2025-11-14, fix updateScript
Date: Sat, 29 Nov 2025 11:31:04 +0000
Message-ID: <466236.patch.11e3087acf7b@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236/commits/11e3087acf7b33ae0d1086ebafcc6b85f4b2fa30
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater incorrectly kept 1.9.3 tag, while 1.9.4 has existed
for a year now
---
 pkgs/by-name/ra/ranger/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index f6b6b89f7bdd..8beaf1154d5c 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -14,12 +14,12 @@
   neoVimSupport ? true,
   improvedEncodingDetection ? true,
   rightToLeftTextSupport ? false,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.3-unstable-2025-11-14";
+  version = "1.9.4-unstable-2025-11-14";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -82,7 +82,9 @@ python3Packages.buildPythonApplication {
       --replace "set preview_images false" "set preview_images true"
   '';
 
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "File manager with minimalistic curses interface";
