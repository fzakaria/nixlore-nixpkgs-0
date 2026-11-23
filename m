From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gap: enable structuredAttrs
Date: Mon, 23 Nov 2026 17:01:42 +0000
Message-ID: <592193.patch.03789d140c6c@nixpkgs.nixlore.dev>
In-Reply-To: <592193@nixpkgs.nixlore.dev>
References: <592193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592193/commits/03789d140c6c635dcce8d5a696af25e48b6d7064
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index 5898426cc58b..32b17dc93f0f 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -110,6 +110,14 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckTarget = "check";
 
+  # like the defaults the Makefile, but use gap from PATH instead of the
+  # one from builddir
+  installCheckFlags = [
+    "TESTGAPcore=gap --quitonbreak -b -q -r"
+    "TESTGAPauto=gap --quitonbreak -b -q -r -m 100m -o 1g -x 80"
+    "TESTGAP=gap --quitonbreak -b -q -r -m 100m -o 1g -x 80 -A"
+  ];
+
   preInstallCheck = ''
     # gap tests check that the home directory exists
     export HOME="$TMP/gap-home"
@@ -120,14 +128,6 @@ stdenv.mkDerivation rec {
 
     # make sure we don't accidentally use the wrong gap binary
     rm -r bin
-
-    # like the defaults the Makefile, but use gap from PATH instead of the
-    # one from builddir
-    installCheckFlagsArray+=(
-      "TESTGAPcore=gap --quitonbreak -b -q -r"
-      "TESTGAPauto=gap --quitonbreak -b -q -r -m 100m -o 1g -x 80"
-      "TESTGAP=gap --quitonbreak -b -q -r -m 100m -o 1g -x 80 -A"
-    )
   '';
 
   postBuild = ''
@@ -154,6 +154,8 @@ stdenv.mkDerivation rec {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Computational discrete algebra system";
     # We are also grateful to ChrisJefferson for previous work on the package,
