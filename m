From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.telethon: 1.42.0 -> 1.44.0
Date: Thu, 16 Jul 2026 15:22:28 +0000
Message-ID: <542620.patch.4881f8d2de94@nixpkgs.nixlore.dev>
In-Reply-To: <542620@nixpkgs.nixlore.dev>
References: <542620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542620/commits/4881f8d2de94f5d99e44c2c183aec57aa848d7bf
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/Lonami/Telethon/blob/v1.44.0/readthedocs/misc/changelog.rst
---
 .../development/python-modules/telethon/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index b33247ebf0bb..0e6f4eb0f68b 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -2,11 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromCodeberg,
-  pythonAtLeast,
   openssl,
   rsa,
   pyaes,
   cryptg,
+  hatchling,
   setuptools,
   pytest-asyncio,
   pytestCheckHook,
@@ -14,24 +14,27 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "telethon";
-  version = "1.42.0";
+  version = "1.44.0";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "Lonami";
     repo = "Telethon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NMHJkSTGR3/tck0k97EfVN9f85PAWst+EZ6G7Tgrt5s=";
+    hash = "sha256-NzLlDwxzLWyySluUazQGPDukT71awCrJZEbjd5T9K/g=";
   };
 
-  disabled = pythonAtLeast "3.14";
-
   postPatch = ''
     substituteInPlace telethon/crypto/libssl.py --replace-fail \
       "ctypes.util.find_library('ssl')" "'${lib.getLib openssl}/lib/libssl.so'"
   '';
 
+  preCheck = ''
+    python setup.py gen
+  '';
+
   build-system = [
+    hatchling
     setuptools
   ];
 
