From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gts: enable strictDeps
Date: Thu, 12 Nov 2026 18:00:08 +0000
Message-ID: <587287.patch.be8bc77e7387@nixpkgs.nixlore.dev>
In-Reply-To: <587287@nixpkgs.nixlore.dev>
References: <587287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587287/commits/be8bc77e7387ffd005e8907ecb6be8b9a665b809
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gts/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gts/package.nix b/pkgs/by-name/gt/gts/package.nix
index d01e075ba22e..19394349e54b 100644
--- a/pkgs/by-name/gt/gts/package.nix
+++ b/pkgs/by-name/gt/gts/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   pkg-config,
   autoreconfHook,
+  bashNonInteractive,
   gettext,
   glib,
   buildPackages,
@@ -29,9 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     glib # required to satisfy AM_PATH_GLIB_2_0
   ];
-  buildInputs = [ gettext ];
+  buildInputs = [
+    bashNonInteractive
+    gettext
+  ];
   propagatedBuildInputs = [ glib ];
 
+  strictDeps = true;
+
   env = {
     # Doesn't build on Darwin with -std=gnu23. Apply uniformly as C standard target is something unlikely to vary across platforms.
     NIX_CFLAGS_COMPILE = "-std=gnu17";
