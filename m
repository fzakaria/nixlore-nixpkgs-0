From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minimal-bootstrap.binutils: 2.47 -> 2.46
Date: Mon, 17 Aug 2026 18:54:52 +0000
Message-ID: <553684.patch.f5b9abb6b843@nixpkgs.nixlore.dev>
In-Reply-To: <553684@nixpkgs.nixlore.dev>
References: <553684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553684/commits/f5b9abb6b843f4aede24312cb3709b0755b074ce
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/binutils/static.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index 740d286fe7a4..f1390cd0a5e3 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -20,11 +20,18 @@
 let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "binutils-static";
-  version = "2.47";
+  # TODO: need to set version to 2.46, but binutils tarball is named as
+  # "2.46.0"
+  # This is due to a mismatch between binutils-with-gold, which is
+  # named as 2.46. The top-level package follows binutils-with-gold,
+  # and the version here is asserted to be older or equal. The version
+  # comparison function from lib considers 2.46.0 to be "newer" than
+  # 2.46.
+  version = "2.46";
 
   src = fetchurl {
-    url = "mirror://gnu/binutils/binutils-${version}.tar.xz";
-    hash = "sha256-FUqyO2AHDo8nATwil38RKUJdZ9HorNbhMBDmF4EeTP8=";
+    url = "mirror://gnu/binutils/binutils-${version}.0.tar.xz";
+    hash = "sha256-11qU9Nc+ekCG91E+Z+Q56Pzcu3Jv/mP0ZhdE5iVrLPI=";
   };
 
   patches = [
@@ -93,7 +100,7 @@ bash.runCommand "${pname}-${version}"
   ''
     # Unpack
     tar xf ${src}
-    cd binutils-${version}
+    cd binutils-${version}.0
 
     # Patch
     ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
