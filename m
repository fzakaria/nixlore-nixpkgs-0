From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wfuzz: drop moot patch
Date: Mon, 02 Mar 2026 08:51:59 +0000
Message-ID: <495753.patch.7177a0807c4e@nixpkgs.nixlore.dev>
In-Reply-To: <495753@nixpkgs.nixlore.dev>
References: <495753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495753/commits/7177a0807c4ed06a73b8f7869ab2ae889b275004
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #493740
---
 pkgs/development/python-modules/wfuzz/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 2fdce5236819..d1d63ab4deaa 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -37,11 +37,6 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "pyparsing>=2.4*" "pyparsing>=2.4"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
