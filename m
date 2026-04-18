From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: patch lld.py to match '64' on basename
Date: Sat, 18 Apr 2026 17:51:48 +0000
Message-ID: <511193.patch.1bf8828bc7d5@nixpkgs.nixlore.dev>
In-Reply-To: <511193@nixpkgs.nixlore.dev>
References: <511193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511193/commits/1bf8828bc7d52d27c6e1da89903f7d7db77a49b8
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scripts/test/lld.py adds --enable-memory64 --bigint when '64' appears
anywhere in the input path. The full Nix build directory is included,
and its nonce digits can contain '64' — non-deterministically triggering
the memory64 flags on unrelated tests (e.g. lld/duplicate_imports.wat)
and causing output mismatches. Match on basename instead.
---
 pkgs/development/compilers/binaryen/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index d521ff984c1c..c6c86cecc7a8 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation rec {
       sed -i '/gtest/d' third_party/CMakeLists.txt
       rmdir test/spec/testsuite
       ln -s ${testsuite} test/spec/testsuite
+      # scripts/test/lld.py checks `'64' in input_path` to enable the
+      # memory64/bigint flags; the full Nix build path leaks digits that
+      # can accidentally contain "64", wrongly triggering those flags for
+      # non-memory64 tests (e.g. duplicate_imports.wat). Match on basename.
+      substituteInPlace scripts/test/lld.py \
+        --replace-fail "'64' in input_path" "'64' in os.path.basename(input_path)"
     else
       cmakeFlagsArray=($cmakeFlagsArray -DBUILD_TESTS=0)
     fi
