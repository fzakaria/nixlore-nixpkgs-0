From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] minimal-bootstrap.binutils-static: 2.46 -> 2.46.1
Date: Mon, 09 Nov 2026 16:53:10 +0000
Message-ID: <585575.patch.003ef17783ff@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/003ef17783ffb347fee9ff3271b5d9c01f7e4af7
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/binutils/static.nix   | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index f1390cd0a5e3..e6e70e0eae94 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -20,18 +20,11 @@
 let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "binutils-static";
-  # TODO: need to set version to 2.46, but binutils tarball is named as
-  # "2.46.0"
-  # This is due to a mismatch between binutils-with-gold, which is
-  # named as 2.46. The top-level package follows binutils-with-gold,
-  # and the version here is asserted to be older or equal. The version
-  # comparison function from lib considers 2.46.0 to be "newer" than
-  # 2.46.
-  version = "2.46";
+  version = "2.46.1";
 
   src = fetchurl {
-    url = "mirror://gnu/binutils/binutils-${version}.0.tar.xz";
-    hash = "sha256-11qU9Nc+ekCG91E+Z+Q56Pzcu3Jv/mP0ZhdE5iVrLPI=";
+    url = "mirror://gnu/binutils/binutils-${version}.tar.xz";
+    hash = "sha256-4SenCcuiTHbeiTbLcIPddo8ozTfrAQSS4vGbcesSlOQ=";
   };
 
   patches = [
@@ -100,7 +93,7 @@ bash.runCommand "${pname}-${version}"
   ''
     # Unpack
     tar xf ${src}
-    cd binutils-${version}.0
+    cd binutils-${version}
 
     # Patch
     ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
