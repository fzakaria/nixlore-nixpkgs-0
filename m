From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdparanoia-iii: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 19:01:15 +0000
Message-ID: <595726.patch.7127d0912cd3@nixpkgs.nixlore.dev>
In-Reply-To: <595726@nixpkgs.nixlore.dev>
References: <595726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595726/commits/7127d0912cd3cdf10a9d306d6fde70f2e03cfec1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cd/cdparanoia-iii/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdparanoia-iii/package.nix b/pkgs/by-name/cd/cdparanoia-iii/package.nix
index 88b11e8aae98..a9300f498f3f 100644
--- a/pkgs/by-name/cd/cdparanoia-iii/package.nix
+++ b/pkgs/by-name/cd/cdparanoia-iii/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://downloads.xiph.org/releases/cdparanoia/cdparanoia-III-${finalAttrs.version}.src.tgz";
-    sha256 = "1pv4zrajm46za0f6lv162iqffih57a8ly4pc69f7y0gfyigb8p80";
+    hash = "sha256-AF20XvTuAX9cMuwST5E6BUbncBQmbGocUN+QKlX+ZN8=";
   };
 
   patches =
@@ -165,6 +165,9 @@ stdenv.mkDerivation (finalAttrs: {
   #    scan_devices.o: file not recognized: file format not recognized
   enableParallelBuilding = false;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://xiph.org/paranoia";
     description = "Tool and library for reading digital audio from CDs";
