From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: Fix on Darwin
Date: Sun, 07 Jun 2026 01:39:41 +0000
Message-ID: <528995.patch.3244b07e04d5@nixpkgs.nixlore.dev>
In-Reply-To: <528995@nixpkgs.nixlore.dev>
References: <528995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528995/commits/3244b07e04d58b5beca5539a7a4bd49d92877db4
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the test test_qbsprofile_rcflags requires gcc to be
available. But, gcc is not available on Darwin since Clang is used. I
considered trying to patch the test - but, that felt like the wrong
thing to do since we already have a number of tests that we are
disabling for not being compatible with Darwin.
---
 pkgs/by-name/co/conan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
index 8d0bcbd356d2..3ca24edfab1e 100644
--- a/pkgs/by-name/co/conan/package.nix
+++ b/pkgs/by-name/co/conan/package.nix
@@ -99,6 +99,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_xcrun"
     "test_xcrun_in_required_by_tool_requires"
     "test_xcrun_in_tool_requires"
+    # Requires gcc to run
+    "test_qbsprofile_rcflags"
   ];
 
   disabledTestPaths = [
