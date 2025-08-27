From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python-qt: fix inputs
Date: Wed, 27 Aug 2025 13:25:22 +0000
Message-ID: <437521.patch.2b187abc9bc2@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/2b187abc9bc2040587722e8bc4fb48852d5c4ac1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/python-qt/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index 2183efa281cf..e9d0bbdf9e1d 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     qmake
+  ];
+
+  buildInputs = [
+    python3
     qtdeclarative
     qtsvg
     qttools
@@ -48,8 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     qtxmlpatterns
   ];
 
-  buildInputs = [ python3 ];
-
   env.QTDIR = "${qtbase}"; # Used to find qtcoreversion.h
 
   # generated cpp is available for many Qt5 versions but not Qt6
