From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkwave: enable strictDeps and __structuredAttrs
Date: Thu, 10 Sep 2026 07:57:54 +0000
Message-ID: <561833.patch.c2399bc962f5@nixpkgs.nixlore.dev>
In-Reply-To: <561833@nixpkgs.nixlore.dev>
References: <561833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561833/commits/c2399bc962f556f932e574ef25e34eee0511a59b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkwave/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtkwave/package.nix b/pkgs/by-name/gt/gtkwave/package.nix
index 2f78f76d05a3..f051500afab4 100644
--- a/pkgs/by-name/gt/gtkwave/package.nix
+++ b/pkgs/by-name/gt/gtkwave/package.nix
@@ -20,12 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gtkwave";
   version = "3.3.127";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://sourceforge/gtkwave/gtkwave-gtk3-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-8Z2i20Oye7zGaXJYQ0UZRaaMOkziMlYuNB1vY7gLVeQ=";
   };
 
   nativeBuildInputs = [
+    gperf
     pkg-config
     wrapGAppsHook3
   ]
@@ -35,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bzip2
     glib
-    gperf
     gtk3
     judy
     tcl
