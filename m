From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] debugedit: 5.0 -> 5.2
Date: Fri, 26 Dec 2025 04:56:50 +0000
Message-ID: <474245.patch.452470f25da4@nixpkgs.nixlore.dev>
In-Reply-To: <474245@nixpkgs.nixlore.dev>
References: <474245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474245/commits/452470f25da4c911613f5142bfb07a3161d6b3d2
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debugedit/package.nix | 40 +++++++++++++++++++++------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/debugedit/package.nix b/pkgs/by-name/de/debugedit/package.nix
index 3cb33da64d0a..7417a7e7790d 100644
--- a/pkgs/by-name/de/debugedit/package.nix
+++ b/pkgs/by-name/de/debugedit/package.nix
@@ -1,31 +1,55 @@
 #TODO@deliciouslytyped The tool seems to unnecessarily force mutable access for the debugedit `-l` feature
 {
   fetchgit,
+  fetchpatch,
   lib,
   stdenv,
   autoreconfHook,
   pkg-config,
   elfutils,
+  xxHash,
   help2man,
   util-linux,
+  cpio,
+  gdb,
+  dwz,
 }:
 stdenv.mkDerivation rec {
   pname = "debugedit";
-  version = "5.0";
+  version = "5.2";
+
+  src = fetchgit {
+    url = "git://sourceware.org/git/debugedit.git";
+    tag = "debugedit-${version}";
+    hash = "sha256-6SOw5t9Hnb9Picx18LwqLwaPieueO6mXl8/vGnU+81E=";
+  };
+
+  patches = [
+    # fix: No build ID note found in ...
+    # caused by gcc not configured to produce build-id by default
+    (fetchpatch {
+      url = "https://sourceware.org/git/?p=debugedit.git;a=commitdiff_plain;h=c011f478dca2c89d52958a8999b99663d14db85d";
+      hash = "sha256-fOjXKA3U1YM+ZMieLhWiXdJj79IJ+iFNH0x+Asn/EMY=";
+    })
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
     help2man
   ];
-  buildInputs = [ elfutils ];
-  nativeCheckInputs = [ util-linux ]; # Tests use `rev`
 
-  src = fetchgit {
-    url = "git://sourceware.org/git/debugedit.git";
-    rev = "debugedit-${version}";
-    sha256 = "VTZ7ybQT3DfKIfK0lH+JiehCJyJ+qpQ0bAn1/f+Pscs=";
-  };
+  buildInputs = [
+    elfutils
+    xxHash
+  ];
+
+  nativeCheckInputs = [
+    util-linux # Tests use `rev`
+    cpio
+    gdb
+    dwz
+  ];
 
   preBuild = ''
     patchShebangs scripts/find-debuginfo.in
