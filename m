From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hashcat: 7.0.0 -> 7.1.1
Date: Tue, 19 Aug 2025 13:42:06 +0000
Message-ID: <434999.patch.686b3253f579@nixpkgs.nixlore.dev>
In-Reply-To: <434999@nixpkgs.nixlore.dev>
References: <434999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434999/commits/686b3253f579a12278394b58e8a55bae4d1138e2
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hashcat/hashcat/releases/tag/v7.1.0
https://github.com/hashcat/hashcat/releases/tag/v7.1.1

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 .../ha/hashcat/0001-python-shebangs.patch     | 42 -------------------
 pkgs/by-name/ha/hashcat/package.nix           |  8 +---
 2 files changed, 2 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/ha/hashcat/0001-python-shebangs.patch

diff --git a/pkgs/by-name/ha/hashcat/0001-python-shebangs.patch b/pkgs/by-name/ha/hashcat/0001-python-shebangs.patch
deleted file mode 100644
index d9715b864036..000000000000
--- a/pkgs/by-name/ha/hashcat/0001-python-shebangs.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/tools/bitlocker2hashcat.py b/tools/bitlocker2hashcat.py
-index f7501a37b..a72fb8c78 100755
---- a/tools/bitlocker2hashcat.py
-+++ b/tools/bitlocker2hashcat.py
-@@ -1,3 +1,5 @@
-+#!/usr/bin/env python3
-+
- # Construct a hash for use with hashcat mode 22100
- # Usage: python3 bitlocker2hashcat.py <bitlocker_image> -o <bitlocker_partition_offset>
- # Hashcat supports modes $bitlocker$0$ and $bitlocker$1$ and therefore this script will output hashes that relate to a VMK protected by a user password only.
-diff --git a/tools/keybag2hashcat.py b/tools/keybag2hashcat.py
-index 83da25c5e..6a30384ac 100755
---- a/tools/keybag2hashcat.py
-+++ b/tools/keybag2hashcat.py
-@@ -1,3 +1,5 @@
-+#!/usr/bin/env python3
-+
- import argparse
- import logging
- import sys
-diff --git a/tools/shiro1-to-hashcat.py b/tools/shiro1-to-hashcat.py
-old mode 100755
-new mode 100644
-index 9619530ef..86ee8e502
---- a/tools/shiro1-to-hashcat.py
-+++ b/tools/shiro1-to-hashcat.py
-@@ -1,3 +1,5 @@
-+#!/usr/bin/env python3
-+
- import os
- import re
- import glob
-diff --git a/tools/veeamvbk2hashcat.py b/tools/veeamvbk2hashcat.py
-index e8d6ac05c..5f6d1977a 100755
---- a/tools/veeamvbk2hashcat.py
-+++ b/tools/veeamvbk2hashcat.py
-@@ -1,3 +1,5 @@
-+#!/usr/bin/env python3
-+
- import argparse
- import binascii
- 
diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
index c4f8f9f6b295..bbc17b29453a 100644
--- a/pkgs/by-name/ha/hashcat/package.nix
+++ b/pkgs/by-name/ha/hashcat/package.nix
@@ -19,17 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hashcat";
-  version = "7.0.0";
+  version = "7.1.1";
 
   src = fetchurl {
     url = "https://hashcat.net/files/hashcat-${version}.tar.gz";
-    sha256 = "sha256-hCtx0NNLAgAFiCR6rp/smg/BMnfyzTpqSSWw8Jszv3U=";
+    sha256 = "sha256-HN9tswWAiNfjiD9jUZtdNF29oBhOyOHhy5hOElXil/A=";
   };
 
-  patches = [
-    ./0001-python-shebangs.patch
-  ];
-
   postPatch = ''
      # MACOSX_DEPLOYMENT_TARGET is defined by the enviroment
      # Remove hardcoded paths on darwin
