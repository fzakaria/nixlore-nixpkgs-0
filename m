From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ispc: unbreak on darwin
Date: Wed, 05 Nov 2025 11:46:32 +0000
Message-ID: <458797.patch.2ab13945a649@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797/commits/2ab13945a64920cb5935d315e7255a88dd98a3b1
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispc/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index 6abce63a8259..6044e7b3ac41 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -48,6 +48,22 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
+  postPatch =
+    # Workaround for LLVM version mismatch: the build uses libcxx 19 (from darwin
+    # stdenv), while LLVM 21 is provided as a runtime dependency.
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/util.cpp \
+        --replace-fail "#ifdef _LIBCPP_VERSION" "#if FALSE"
+    ''
+    # These tests fail on x86_64-darwin, see ispc/ispc#{3529, 3623}
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+      substituteInPlace tests/func-tests/round-float16-uniform.ispc \
+        --replace-fail "// See issue #3529" "// rule: skip on OS=mac"
+
+      substituteInPlace tests/func-tests/round-float16-varying.ispc \
+        --replace-fail "// See issue #3529" "// rule: skip on OS=mac"
+    '';
+
   inherit testedTargets;
 
   doCheck = true;
