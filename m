From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pywinbox: fix build
Date: Thu, 04 Sep 2025 21:59:54 +0000
Message-ID: <440258.patch.84c321256b8c@nixpkgs.nixlore.dev>
In-Reply-To: <440258@nixpkgs.nixlore.dev>
References: <440258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440258/commits/84c321256b8caf40b31021d7b406a4ba61b21b6e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywinbox/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pywinbox/default.nix b/pkgs/development/python-modules/pywinbox/default.nix
index 6d857e11fa22..29d87942bd17 100644
--- a/pkgs/development/python-modules/pywinbox/default.nix
+++ b/pkgs/development/python-modules/pywinbox/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
@@ -7,6 +8,8 @@
   ewmhlib,
   xlib,
   typing-extensions,
+  pyobjc-core,
+  pyobjc-framework-Cocoa,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +30,10 @@ buildPythonPackage rec {
     ewmhlib
     xlib
     typing-extensions
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    pyobjc-core
+    pyobjc-framework-Cocoa
   ];
 
   # requires x session (use ewmhlib)
