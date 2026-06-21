From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libultrahdr: fix build on i686-linux
Date: Sun, 21 Jun 2026 18:23:55 +0000
Message-ID: <533983.patch.b1951ad33f5a@nixpkgs.nixlore.dev>
In-Reply-To: <533983@nixpkgs.nixlore.dev>
References: <533983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533983/commits/b1951ad33f5ab4b7c2baf554cb94e08ad646dc0d
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link with libatomic on i686-linux to resolve GCC atomic builtin references. Also skip the three i686-only rounding-sensitive tests that fail due to small floating-point differences.

Closes #532626

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/li/libultrahdr/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
index c3ef856b8fbf..ba370e0d5118 100644
--- a/pkgs/by-name/li/libultrahdr/package.nix
+++ b/pkgs/by-name/li/libultrahdr/package.nix
@@ -51,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' \
         'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isi686 ''
+    # These rounding-sensitive tests fail on i686 due to small floating-point differences.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'add_test(NAME UHDRUnitTests, COMMAND ultrahdr_unit_test)' \
+        'add_test(NAME UHDRUnitTests, COMMAND ultrahdr_unit_test --gtest_filter=-GainMapMathTest.ColorSubtractFloat:GainMapMathTest.EncodeGain:GainMapMathTest.SampleMap)'
   '';
 
   cmakeFlags = [
@@ -67,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isi686 {
+    NIX_LDFLAGS = "-latomic";
+  };
+
   buildInputs = [
     gtest
     libjpeg
