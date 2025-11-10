From: "Jon Erling Hustadnes" <jonerling.hustadnes@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonelib-gfx: 4.8.7 -> 4.9.0
Date: Mon, 10 Nov 2025 21:17:37 +0000
Message-ID: <460478.patch.6ad23776e36e@nixpkgs.nixlore.dev>
In-Reply-To: <460478@nixpkgs.nixlore.dev>
References: <460478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460478/commits/6ad23776e36e1857d757a06238632ccef1b9666d
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build now also requires `libfontconfig`

Also corrects the curl command in the comment example for retrieving the
latest version information.
---
 pkgs/by-name/to/tonelib-gfx/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index 75034309006b..7993e32434ad 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -8,6 +8,7 @@
   freetype,
   libglvnd,
   curl,
+  fontconfig,
   libxcursor,
   libxinerama,
   libxrandr,
@@ -17,21 +18,21 @@
 
 stdenv.mkDerivation rec {
   pname = "tonelib-gfx";
-  version = "4.8.7";
+  version = "4.9.0";
 
   # It's hard to find out when a release happens and what version that release is,
   #  without visiting the site directly.
   #
   # The following command can retrieve the latest released version.
   # curl --silent https://tonelib.net/downloads.html | \
-  #     grep -P 'ToneLib GFX</h3' -A3 | \
+  #     grep -P '>ToneLib GFX<' -A3 | \
   #     sed -nE 's/^.*Version: ([0-9.]+).*/\1/p'
   #
   # The following command gives us the URL for the latest release without intermediate redirects.
   # curl --head 'https://www.tonelib.net/download.php?id=gfx&os=lnx'
   src = fetchurl {
-    url = "https://tonelib.vip/download/24-10-24/ToneLib-GFX-amd64.deb";
-    hash = "sha256-2ao6tTRbPMpE2Y/7/gwQN3G5Z6Uu+SQel9o1ejwD9v4=";
+    url = "https://tonelib.vip/download/25-11-10/ToneLib-GFX-amd64.deb";
+    hash = "sha256-WL9kV50R5AGG57I5IkNz7EKd4NPlf0iO+QiE8k+E26Q=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = map lib.getLib [
     curl
+    fontconfig
     libxcursor
     libxinerama
     libxrandr
