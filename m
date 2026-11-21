From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3-image: pick patch for CVE-2026-117557
Date: Sat, 21 Nov 2026 18:46:13 +0000
Message-ID: <591411.patch.9def2611b43d@nixpkgs.nixlore.dev>
In-Reply-To: <591411@nixpkgs.nixlore.dev>
References: <591411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591411/commits/9def2611b43ddddf1ad09bf5e78bcfac62615349
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nvd.nist.gov/vuln/detail/cve-2026-117557 and https://github.com/libsdl-org/SDL_image/issues/769 for details.
---
 pkgs/by-name/sd/sdl3-image/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index b57f6bb5d48c..b8b6658943e3 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   validatePkgConfig,
   libpng,
   libjpeg,
@@ -35,7 +36,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-knu9AXyCrO9WDcJwu3+1MmkJDYkli5bbwnqpMErIIzs=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-117557.patch";
+      url = "https://github.com/libsdl-org/SDL_image/commit/5cfbe85f3a783417eec4d5aa0660b40c2cff5292.patch";
+      hash = "sha256-mcwXphjE5haGrWmH0oQBUY3TigJas4dRRD2Rd7PJ1vI=";
+    })
+  ];
+
   strictDeps = true;
+  __structuredAttrs = true;
   doCheck = true;
 
   nativeBuildInputs = [
