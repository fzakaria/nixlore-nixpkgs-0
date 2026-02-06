From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quake3e: 2024-09-02-dev -> 2025-10-14
Date: Fri, 06 Feb 2026 18:41:55 +0000
Message-ID: <487720.patch.2c1f2c04c28f@nixpkgs.nixlore.dev>
In-Reply-To: <487720@nixpkgs.nixlore.dev>
References: <487720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487720/commits/2c1f2c04c28f4161b0f549d1309e4c7d3164a5c5
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake3e/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index 0e8928023a9d..daa85df484a1 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -19,15 +19,15 @@
 let
   arch = if stdenv.hostPlatform.isx86_64 then "x64" else stdenv.hostPlatform.parsed.cpu.name;
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "Quake3e";
-  version = "2024-09-02-dev";
+  version = "2025-10-14";
 
   src = fetchFromGitHub {
     owner = "ec-";
     repo = "Quake3e";
-    rev = "b6e7ce4f78711e1c9d2924044a9a9d8a9db7020f";
-    sha256 = "sha256-tQgrHiP+QhBzcUnHRwzaDe38Th0uDt450fra8O3Vjqc=";
+    tag = finalAttrs.version;
+    sha256 = "sha256-3Ij0GEPXdl7Lhp9o1Zdwg1tcLgFEay686QjhSlh8iAo=";
   };
 
   nativeBuildInputs = [
@@ -87,4 +87,4 @@ stdenv.mkDerivation {
       alx
     ];
   };
-}
+})
