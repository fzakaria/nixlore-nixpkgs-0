From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyimg4: mark broken
Date: Sat, 07 Mar 2026 03:31:55 +0000
Message-ID: <497437.patch.ef300f432152@nixpkgs.nixlore.dev>
In-Reply-To: <497437@nixpkgs.nixlore.dev>
References: <497437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497437/commits/ef300f432152c12f272bcfe4d4cbc3c593505dff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyimg4/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyimg4/default.nix b/pkgs/development/python-modules/pyimg4/default.nix
index eced828111dc..2afacff46928 100644
--- a/pkgs/development/python-modules/pyimg4/default.nix
+++ b/pkgs/development/python-modules/pyimg4/default.nix
@@ -66,6 +66,8 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    # https://github.com/m1stadev/PyIMG4/pull/59
+    broken = lib.versionAtLeast asn1.version "3";
     changelog = "https://github.com/m1stadev/PyIMG4/releases/tag/${src.tag}";
     description = "Python library/CLI tool for parsing Apple's Image4 format";
     homepage = "https://github.com/m1stadev/PyIMG4";
