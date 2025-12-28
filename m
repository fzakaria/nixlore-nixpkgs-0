From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] findutils: use finalAttrs
Date: Sun, 28 Dec 2025 15:08:38 +0000
Message-ID: <474817.patch.456bb9c3a1c4@nixpkgs.nixlore.dev>
In-Reply-To: <474817@nixpkgs.nixlore.dev>
References: <474817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474817/commits/456bb9c3a1c4259b2031e8071de567cff20cf545
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1c4b7e167905307abd58f3fb4a17a515c48dbd4)
---
 pkgs/tools/misc/findutils/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 1c87156a1c95..a93cb12a5e16 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -12,12 +12,12 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "findutils";
   version = "4.10.0";
 
   src = fetchurl {
-    url = "mirror://gnu/findutils/findutils-${version}.tar.xz";
+    url = "mirror://gnu/findutils/findutils-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-E4fgtn/yR9Kr3pmPkN+/cMFJE5Glnd/suK5ph4nwpPU=";
   };
 
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
   passthru.updateScript = directoryListingUpdater {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     url = "https://ftp.gnu.org/gnu/findutils/";
   };
 
@@ -106,4 +106,4 @@ stdenv.mkDerivation rec {
     mainProgram = "find";
     maintainers = [ lib.maintainers.mdaniels5757 ];
   };
-}
+})
