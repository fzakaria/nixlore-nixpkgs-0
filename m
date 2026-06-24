From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] quickder: Switch to native namespace package style
Date: Wed, 24 Jun 2026 19:15:21 +0000
Message-ID: <535045.patch.dce4c1b17a69@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045/commits/dce4c1b17a6911a15df70e88bcf6544f866742c0
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs updated setuptools to major version 82 which no longer supports
`pkg_resources`. Dropping the `__init__.py` file in the Python
subdirectory is sufficient to switch to the native namespace package
structure.
---
 pkgs/by-name/qu/quickder/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quickder/package.nix b/pkgs/by-name/qu/quickder/package.nix
index 8b722a128d70..adcf22f2278c 100644
--- a/pkgs/by-name/qu/quickder/package.nix
+++ b/pkgs/by-name/qu/quickder/package.nix
@@ -68,7 +68,8 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    substituteInPlace setup.py --replace 'pyparsing==' 'pyparsing>='
+    substituteInPlace setup.py --replace-fail 'pyparsing==' 'pyparsing>='
+    rm python/__init__.py
   '';
 
   doCheck = true;
