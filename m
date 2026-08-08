From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scummvm: 2026.1.0 -> 2026.3.0
Date: Sat, 08 Aug 2026 23:36:38 +0000
Message-ID: <550642.patch.7d1afed48e67@nixpkgs.nixlore.dev>
In-Reply-To: <550642@nixpkgs.nixlore.dev>
References: <550642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550642/commits/7d1afed48e67aa301107b61a59037a2b7186f648
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scummvm/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
index ab8660f0a620..f5e7e93de99e 100644
--- a/pkgs/by-name/sc/scummvm/package.nix
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -20,18 +20,19 @@
   SDL2,
   zlib,
   cctools,
+  fetchpatch,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scummvm";
-  version = "2026.1.0";
+  version = "2026.3.0";
 
   src = fetchFromGitHub {
     owner = "scummvm";
     repo = "scummvm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wgMOhQ6yHk4dG94J4EdHTxsaCqapyFhJU1GjRuQY8TY=";
+    hash = "sha256-wFEYg3hRVNVlxpw3xP8O8s4ILKy487k5hyWENaLiOlw=";
   };
 
   nativeBuildInputs = [ nasm ];
@@ -76,6 +77,14 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail ${stdenv.hostPlatform.config}-ranlib ${cctools}/bin/ranlib
   '';
 
+  patches = [
+    # Nancy Drew build error. Remove after next release.
+    (fetchpatch {
+      url = "https://github.com/scummvm/scummvm/commit/e2ef63e84123c199ab55de445e406aa626147e10.patch";
+      hash = "sha256-sdabI0W6Apav/pgGBxY+usHUakxECZtYu2tdyi8gojk=";
+    })
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
 
   passthru = {
