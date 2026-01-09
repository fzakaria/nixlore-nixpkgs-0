From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-pasta: disable for python 3.14
Date: Fri, 09 Jan 2026 01:10:04 +0000
Message-ID: <478249.patch.5943075c73a9@nixpkgs.nixlore.dev>
In-Reply-To: <478249@nixpkgs.nixlore.dev>
References: <478249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478249/commits/5943075c73a91ee153ce72f08e05f47b4b6237bc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-pasta/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/google-pasta/default.nix b/pkgs/development/python-modules/google-pasta/default.nix
index f252434b319e..13c9f6ba4743 100644
--- a/pkgs/development/python-modules/google-pasta/default.nix
+++ b/pkgs/development/python-modules/google-pasta/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
+  pythonAtLeast,
   setuptools,
   six,
 }:
@@ -17,6 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-yfLI38j5bQ1YCCmZIHIb4wye7DfyOJ8okE9FRWXIoW4=";
   };
 
+  # Hasn't had a release in six years. Effectively unmaintained.
+  disabled = pythonAtLeast "3.14";
+
   postPatch = ''
     substituteInPlace pasta/augment/inline_test.py \
       --replace-fail assertRaisesRegexp assertRaisesRegex
