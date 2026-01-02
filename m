From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: fix build on aarch64/riscv64 with gcc15
Date: Fri, 02 Jan 2026 03:02:32 +0000
Message-ID: <476106.patch.ea2aba65e80a@nixpkgs.nixlore.dev>
In-Reply-To: <476106@nixpkgs.nixlore.dev>
References: <476106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476106/commits/ea2aba65e80abe24377e5beb378ed1fbc7461960
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/binaryen/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 1752e5a2cf3a..5955fea3e628 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -4,6 +4,7 @@
   cmake,
   python3,
   fetchFromGitHub,
+  fetchpatch2,
   emscripten,
   gtest,
   lit,
@@ -29,6 +30,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-QG8ZhvjcTbhIfYkVfrjxd97v9KaG/A8jO69rPg99/ME=";
   };
 
+  patches = [
+    # TODO: remove at next release
+    # fix build on aarch64/riscv64 with gcc15 but bug exists on all platforms.
+    (fetchpatch2 {
+      name = "fix-uninitialized-small-vector.patch";
+      # https://github.com/WebAssembly/binaryen/pull/8094
+      url = "https://github.com/WebAssembly/binaryen/commit/3ff3762bf7c83edcdfccad522de640f2b0928ae2.patch?full_index=1";
+      hash = "sha256-lhrXQJAaQ/4ofnpyVqhD08IuDxPRc7UPyZ8DoCfM9NE=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     python3
