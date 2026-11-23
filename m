From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] SDL2_image: pick patch for CVE-2026-117557
Date: Mon, 23 Nov 2026 08:15:44 +0000
Message-ID: <592008.patch.c71e1f3e011c@nixpkgs.nixlore.dev>
In-Reply-To: <592008@nixpkgs.nixlore.dev>
References: <592008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592008/commits/c71e1f3e011cd5ab9fa8da69c024d2459362e7fc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nvd.nist.gov/vuln/detail/cve-2026-117557 and https://github.com/libsdl-org/SDL_image/issues/769 for details.

(cherry picked from commit 7b556b533e8da8487a1b5b69c1e69902e0fdc78f)
---
 pkgs/by-name/sd/SDL2_image/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index 401f1191aeff..bf88762d9895 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -3,6 +3,7 @@
   SDL2,
   autoreconfHook,
   fetchurl,
+  fetchpatch,
   libjpeg,
   libpng,
   libtiff,
@@ -25,6 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OT9e+1BTbsE8pPSv+2nMmWbTw/lp5sXnAfrd+fl4U4E=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-117557.patch";
+      url = "https://github.com/libsdl-org/SDL_image/commit/5cfbe85f3a783417eec4d5aa0660b40c2cff5292.patch";
+      hash = "sha256-mcwXphjE5haGrWmH0oQBUY3TigJas4dRRD2Rd7PJ1vI=";
+    })
+  ];
+
   nativeBuildInputs = [
     SDL2
     autoreconfHook
