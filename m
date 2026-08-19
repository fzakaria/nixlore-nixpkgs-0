From: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.udsoncan: enable automatic updates
Date: Wed, 19 Aug 2026 10:33:14 +0000
Message-ID: <554243.patch.ea1933ed3c20@nixpkgs.nixlore.dev>
In-Reply-To: <554243@nixpkgs.nixlore.dev>
References: <554243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554243/commits/ea1933ed3c202940a9db5248d5c3e24a83d7842f
X-GitHub-Login: WOnder93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally omitted this line because I didn't know what it was for.
Now I looked it up and realized it's a very good thing to have :) (and
working out of the box).
---
 pkgs/development/python-modules/udsoncan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/udsoncan/default.nix b/pkgs/development/python-modules/udsoncan/default.nix
index 575c51ead647..bacb49129417 100644
--- a/pkgs/development/python-modules/udsoncan/default.nix
+++ b/pkgs/development/python-modules/udsoncan/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     "udsoncan"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python implementation of UDS (ISO-14229) standard";
     homepage = "https://github.com/pylessard/python-udsoncan";
