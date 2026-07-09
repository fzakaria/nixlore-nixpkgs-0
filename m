From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/42] rPackages.Apollonius: fix dependencies
Date: Thu, 09 Jul 2026 14:50:08 +0000
Message-ID: <540016.patch.89f08e4a0b1b@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/89f08e4a0b1b2cc76f470fcadbc2a83634cee28b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 226a6ccc6e18..985b9bb2494b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -412,11 +412,7 @@ let
   packagesWithNativeBuildInputs = {
     adimpro = [ pkgs.imagemagick ];
     animation = [ pkgs.which ];
-    Apollonius = with pkgs; [
-      pkg-config
-      gmp.dev
-      mpfr.dev
-    ];
+    Apollonius = [ pkgs.pkg-config ];
     arrow =
       with pkgs;
       [
@@ -1084,6 +1080,10 @@ let
       openpam
       libpq
     ];
+    Apollonius = with pkgs; [
+      gmp
+      mpfr
+    ];
     asciicast = with pkgs; [
       bzip2.dev
       icu.dev
