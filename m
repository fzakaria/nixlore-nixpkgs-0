From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parmetis: fix the install name on darwin
Date: Wed, 04 Nov 2026 05:34:26 +0000
Message-ID: <582998.patch.fa666dcaee71@nixpkgs.nixlore.dev>
In-Reply-To: <582998@nixpkgs.nixlore.dev>
References: <582998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582998/commits/fa666dcaee71c24eb122c7c67fb2a67fc76539c4
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, downstream consumers that link against parmetis are currently
broken since the dylib install name (`@rpath/libparmetis.dylib`) is not
overwritten. The parmetis package replaces Nixpkgs' usual CMake
`configurePhase`, which switches to absolute install names for the dylibs.

This commit patches the Nixpkgs build to add the `fixDarwinDylibNames`
hook on Darwin, which corrects the dylib install names.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/parmetis/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index 531951c5c510..da3fb9ed995e 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  fixDarwinDylibNames,
   gklib,
   metis,
   mpi,
@@ -24,7 +25,8 @@ stdenv.mkDerivation {
       --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  nativeBuildInputs = [ cmake ];
+  # The custom configurePhase bypasses the CMake hook's install name dir.
+  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   enableParallelBuilding = true;
   buildInputs = [
     gklib
