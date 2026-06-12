From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efficient-compression-tool: fix segfault with gcc15
Date: Fri, 12 Jun 2026 13:48:25 +0000
Message-ID: <531038.patch.f08c2075b727@nixpkgs.nixlore.dev>
In-Reply-To: <531038@nixpkgs.nixlore.dev>
References: <531038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531038/commits/f08c2075b727aed82d6c5222eab7a749b8703020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c082c9e1504fd80c603cb2cec000c473d5fd6f4e)
---
 .../ect-gcc-15-O3-fix.patch                         | 13 +++++++++++++
 .../ef/efficient-compression-tool/package.nix       |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ef/efficient-compression-tool/ect-gcc-15-O3-fix.patch

diff --git a/pkgs/by-name/ef/efficient-compression-tool/ect-gcc-15-O3-fix.patch b/pkgs/by-name/ef/efficient-compression-tool/ect-gcc-15-O3-fix.patch
new file mode 100644
index 000000000000..f4c6221058e3
--- /dev/null
+++ b/pkgs/by-name/ef/efficient-compression-tool/ect-gcc-15-O3-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/src/LzFind.c b/src/LzFind.c
+index 98d0ac6..f1bee55 100755
+--- a/src/LzFind.c
++++ b/src/LzFind.c
+@@ -229,7 +229,7 @@ static unsigned short * GetMatches2(UInt32 lenLimit, UInt32 curMatch, UInt32 pos
+     const unsigned char* _min = min;
+     unsigned cnt = 0;
+     if (_min < pb - (rle_len - len)) {_min = pb - (rle_len - len);}
+-    while (rle_pos > _min && *(uint64_t*)(rle_pos - 8) == starter_full) {rle_pos-=8; cnt+=8;}
++    while (rle_pos > _min && *(__typeof__(const uint64_t __attribute__((aligned(1))))*)(rle_pos - 8) == starter_full) {rle_pos-=8; cnt+=8;}
+     if (cnt) {
+       if (cnt + len > rle_len - 1) {cnt = rle_len - 1 - len;}
+       curMatch_rle -= cnt;
diff --git a/pkgs/by-name/ef/efficient-compression-tool/package.nix b/pkgs/by-name/ef/efficient-compression-tool/package.nix
index 10da59dc6f3b..6871e59a01f7 100644
--- a/pkgs/by-name/ef/efficient-compression-tool/package.nix
+++ b/pkgs/by-name/ef/efficient-compression-tool/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # from https://github.com/fhanau/Efficient-Compression-Tool/issues/145
+    ./ect-gcc-15-O3-fix.patch
+  ];
+
   # devendor libpng
   postPatch = ''
     substituteInPlace src/CMakeLists.txt \
