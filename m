From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] parallel: remove `with lib`
Date: Sun, 28 Sep 2025 09:53:52 +0000
Message-ID: <446868.patch.791de5a4b772@nixpkgs.nixlore.dev>
In-Reply-To: <446868@nixpkgs.nixlore.dev>
References: <446868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446868/commits/791de5a4b772d79022e9b77308176f945363ddf7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
index 3ec39ba0bf25..b9ff9d0d9e85 100644
--- a/pkgs/by-name/pa/parallel/package.nix
+++ b/pkgs/by-name/pa/parallel/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Shell tool for executing jobs in parallel";
     longDescription = ''
       GNU Parallel is a shell tool for executing jobs in parallel.  A job
@@ -78,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
       programs.
     '';
     homepage = "https://www.gnu.org/software/parallel/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
       pSub
       tomberek
     ];
