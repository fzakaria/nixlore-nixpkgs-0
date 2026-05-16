From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausaxs: 1.2.0 -> 1.2.3
Date: Sat, 16 May 2026 08:57:55 +0000
Message-ID: <520769.patch.bed7140de825@nixpkgs.nixlore.dev>
In-Reply-To: <520769@nixpkgs.nixlore.dev>
References: <520769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520769/commits/bed7140de825d1765cf52912201f163b2533fca3
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AUSAXS/AUSAXS/compare/v1.2.0...v1.2.3
---
 pkgs/by-name/au/ausaxs/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
index 15e43eae4a9f..17d73244cb61 100644
--- a/pkgs/by-name/au/ausaxs/package.nix
+++ b/pkgs/by-name/au/ausaxs/package.nix
@@ -68,13 +68,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausaxs";
-  version = "1.2.0";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "AUSAXS";
     repo = "AUSAXS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vTuQsg76p0WHPadwqBdDGBSNgNmr5TxuwlNj47P+sa8=";
+    hash = "sha256-USu0/hfccEnwMccsyQDe1l2hQq9ISQe8WjdduaLJAqs=";
   };
 
   patches = [ ./cmake-no-fetchcontent.patch ];
@@ -88,10 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     cp --recursive --no-preserve=mode ${asio} asio
     cp --recursive --no-preserve=mode ${cycfi_infra} cycfi_infra
     patch -p1 -d elements < ${./elements-cmake-no-fetchcontent.patch}
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "-mavx" "${
-        lib.optionalString (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux) "-msse3"
-      }"
   '';
 
   nativeBuildInputs = [
