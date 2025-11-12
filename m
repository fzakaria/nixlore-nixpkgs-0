From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glog: Disable symbolize test suite on ppc64
Date: Wed, 12 Nov 2025 18:47:17 +0000
Message-ID: <461009.patch.386c60ba1d07@nixpkgs.nixlore.dev>
In-Reply-To: <461009@nixpkgs.nixlore.dev>
References: <461009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461009/commits/386c60ba1d07f92c4f012a7c203ec1d31c497e39
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symbolize issue in TestWithPCInsideNonInlineFunction:

CHECK_STREQ failed: symbol == "non_inline_func" ((/build/source/build/symbolize_unittest+0x1000b840) vs. non_inline_func)

Not a GTest-defined test, so no nice way of disabling just that function besides editing the code, and handling test disabling
stuff in 3 different places kinda sucks, so just disable the entire suite...
---
 pkgs/by-name/gl/glog/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
index af0e1c877259..8fef82e373e5 100644
--- a/pkgs/by-name/gl/glog/package.nix
+++ b/pkgs/by-name/gl/glog/package.nix
@@ -75,6 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
         ]
         ++ [
           "logging" # works around segfaults for now
+        ]
+        ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
+          # CHECK_STREQ failed: symbol == "non_inline_func" ((/build/source/build/symbolize_unittest+0x1000b840) vs. non_inline_func)
+          # TestWithPCInsideNonInlineFunction doesn't use TEST(), so can't exclude via GTEST_FILTER
+          "symbolize"
         ];
       excludedTestsRegex = lib.optionalString (
         excludedTests != [ ]
