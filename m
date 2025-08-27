From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gepetto-viewer: python-qt is optional
Date: Wed, 27 Aug 2025 09:12:18 +0000
Message-ID: <437457.patch.c597d45a0f28@nixpkgs.nixlore.dev>
In-Reply-To: <437457@nixpkgs.nixlore.dev>
References: <437457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437457/commits/c597d45a0f28400e2d80d2e8332f3a874fa0a902
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So deactivate it by default to fix build following
https://github.com/NixOS/nixpkgs/pull/435067
---
 pkgs/by-name/ge/gepetto-viewer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
index ed7eb146f06f..0d5fb0840fc5 100644
--- a/pkgs/by-name/ge/gepetto-viewer/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer/package.nix
@@ -16,6 +16,8 @@
   qgv,
   stdenv,
   runCommand,
+
+  withPythonQt ? false,
 }:
 let
   gepetto-viewer = stdenv.mkDerivation (finalAttrs: {
@@ -43,8 +45,10 @@ let
 
     buildInputs = [
       python3Packages.boost
-      python3Packages.python-qt
       libsForQt5.qtbase
+    ]
+    ++ lib.optionals withPythonQt [
+      python3Packages.python-qt
     ];
 
     nativeBuildInputs = [
