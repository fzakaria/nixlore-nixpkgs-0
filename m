From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] libirc: fix build for cmake4
Date: Sun, 16 Nov 2025 19:52:46 +0000
Message-ID: <462340.patch.385979548c9b@nixpkgs.nixlore.dev>
In-Reply-To: <462340@nixpkgs.nixlore.dev>
References: <462340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462340/commits/385979548c9b9c351137f8915ed5178676840f12
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libirc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libirc/default.nix b/pkgs/development/libraries/libirc/default.nix
index d14179fd571a..69f934e9604a 100644
--- a/pkgs/development/libraries/libirc/default.nix
+++ b/pkgs/development/libraries/libirc/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail 'cmake_minimum_required(VERSION 3.0)' 'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   cmakeFlags = [
     "-DQT5_BUILD=1"
     "-DQt5Core_DIR=${qtbase.dev}/lib/cmake/Qt5Core"
