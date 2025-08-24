From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sentence-transformers: disable hanging tests on darwin
Date: Sun, 24 Aug 2025 04:27:37 +0000
Message-ID: <436357.patch.e3753cbcc2f1@nixpkgs.nixlore.dev>
In-Reply-To: <436357@nixpkgs.nixlore.dev>
References: <436357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436357/commits/e3753cbcc2f1987264cd40dced0605cfe626dc29
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix hydra timeouts, e.g. see:
https://hydra.nixos.org/build/305929387
---
 .../python-modules/sentence-transformers/default.nix         | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 178e75aae18d..0d1bb64536a9 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -108,6 +109,10 @@ buildPythonPackage rec {
     # NameError: name 'ParallelismConfig' is not defined
     "test_hf_argument_parser"
     "test_hf_argument_parser_incorrect_string_arguments"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+    # These sparse tests also time out, on x86_64-darwin.
+    "sim_sparse"
   ];
 
   disabledTestPaths = [
