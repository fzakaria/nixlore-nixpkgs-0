From: "Pignated" <91336649+Pignated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] ufbt: change how build inputs are layed out
Date: Tue, 10 Mar 2026 01:22:18 +0000
Message-ID: <498413.patch.a9aa3fa3cb0a@nixpkgs.nixlore.dev>
In-Reply-To: <498413@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413/commits/a9aa3fa3cb0ac2360c6d5ba2fac3eaaad5a3cf09
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/uf/ufbt/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index c43862612599..b3675ebd4ee0 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -70,11 +70,19 @@ python3Packages.buildPythonApplication rec {
     ln -s ${gcc-arm-13-2}/bin/arm-none-eabi-gdb $out/bin/arm-none-eabi-gdb-py3
   '';
 
-  nativeBuildInputs = [
-    python3Packages.setuptools-git-versioning
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-git-versioning
   ];
 
-  propagatedBuildInputs = [ ufbt-python ];
+  dependencies = with python3Packages; [
+    pyserial
+    oslex
+    ansi
+    protobuf
+    pyelftools
+    colorlog
+  ];
   makeWrapperArgs = [
     "--set FBT_NOENV 1"
     "--set UFBT_SDK_PATH ${flipper-sdk}"
