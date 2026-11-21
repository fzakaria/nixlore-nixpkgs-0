From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL2_image: pick patch for CVE-2026-117557
Date: Sat, 21 Nov 2026 18:46:12 +0000
Message-ID: <591411.patch.7b556b533e8d@nixpkgs.nixlore.dev>
In-Reply-To: <591411@nixpkgs.nixlore.dev>
References: <591411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591411/commits/7b556b533e8da8487a1b5b69c1e69902e0fdc78f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nvd.nist.gov/vuln/detail/cve-2026-117557 and https://github.com/libsdl-org/SDL_image/issues/769 for details.
---
 pkgs/by-name/sd/SDL2_image/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index d512054c43ed..6f88813bd02d 100644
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
@@ -26,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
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
   outputs = [
     "out"
     "dev"
