From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honggfuzz: patch in support for gcc15
Date: Mon, 05 Jan 2026 02:03:22 +0000
Message-ID: <477016.patch.36940de88c7f@nixpkgs.nixlore.dev>
In-Reply-To: <477016@nixpkgs.nixlore.dev>
References: <477016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477016/commits/36940de88c7fb50016eaaeffba3c0a550e06c831
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honggfuzz/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ho/honggfuzz/package.nix b/pkgs/by-name/ho/honggfuzz/package.nix
index 06f40e8b8a5d..9fa9071c091b 100644
--- a/pkgs/by-name/ho/honggfuzz/package.nix
+++ b/pkgs/by-name/ho/honggfuzz/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   makeWrapper,
   clang,
   llvm,
@@ -22,6 +23,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-/ra6g0qjjC8Lo8/n2XEbwnZ95yDHcGhYd5+TTvQ6FAc=";
   };
 
+  patches = [
+    # [PATCH] mangle: support gcc-15 with __attribute__((nonstring))
+    (fetchpatch2 {
+      url = "https://github.com/google/honggfuzz/commit/4cfa62f4fdb56e3027c1cb3aecf04812e786f0fd.patch?full_index=1";
+      hash = "sha256-79/GZfqTH1o/21P7At5ZPmvcCSYWAsVakSv5dNCT+XI=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace hfuzz_cc/hfuzz-cc.c \
       --replace '"clang' '"${clang}/bin/clang'
