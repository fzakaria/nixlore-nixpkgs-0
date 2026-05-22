From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: fix Darwin dylib install names
Date: Fri, 22 May 2026 07:03:19 +0000
Message-ID: <522933.patch.497dd138cad7@nixpkgs.nixlore.dev>
In-Reply-To: <522933@nixpkgs.nixlore.dev>
References: <522933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522933/commits/497dd138cad7c56aa5ac19ef936b49a875214193
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index b67fa5f4e3a3..2b336f722305 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  fixDarwinDylibNames,
   removeReferencesTo,
   cppSupport ? true,
   fortranSupport ? false,
@@ -79,6 +80,7 @@ stdenv.mkDerivation rec {
     removeReferencesTo
     cmake
   ]
+  ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
   ++ optional fortranSupport fortran;
 
   buildInputs =
