From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.llvm: drop a test on loongarch64
Date: Thu, 17 Jul 2025 12:33:29 +0000
Message-ID: <426088.patch.9be70d9ad13e@nixpkgs.nixlore.dev>
In-Reply-To: <426088@nixpkgs.nixlore.dev>
References: <426088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426088/commits/9be70d9ad13edc388bea9649ecbfecd32c08d6ae
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 519de80c8f8e..2a8f8f169eab 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -519,6 +519,14 @@ stdenv.mkDerivation (
           # Fails in sandbox
           substituteInPlace unittests/Support/LockFileManagerTest.cpp --replace-fail "Basic" "DISABLED_Basic"
         ''
+      +
+        # https://github.com/llvm/llvm-project/issues/149616
+        optionalString stdenv.hostPlatform.isLoongArch64 ''
+          substituteInPlace unittests/tools/llvm-exegesis/X86/SnippetRepetitorTest.cpp \
+            --replace-fail \
+              "TEST_F(X86SnippetRepetitorTest, Loop)" \
+              "TEST_F(X86SnippetRepetitorTest, DISABLED_Loop)"
+        ''
       + ''
         patchShebangs test/BugPoint/compile-custom.ll.py
       ''
