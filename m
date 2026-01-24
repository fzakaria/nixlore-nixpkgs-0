From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] brotab: 1.4.2 -> 1.5.0
Date: Sat, 24 Jan 2026 18:05:14 +0000
Message-ID: <483416.patch.d5588763c0ab@nixpkgs.nixlore.dev>
In-Reply-To: <483416@nixpkgs.nixlore.dev>
References: <483416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483416/commits/d5588763c0abd08f326dc95b5a4b79f343a6429e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/balta2ar/brotab/compare/1.4.2...1.5.0
---
 pkgs/by-name/br/brotab/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/br/brotab/package.nix b/pkgs/by-name/br/brotab/package.nix
index f34acc69bb54..61cbf7603302 100644
--- a/pkgs/by-name/br/brotab/package.nix
+++ b/pkgs/by-name/br/brotab/package.nix
@@ -1,31 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "brotab";
-  version = "1.4.2";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "balta2ar";
     repo = "brotab";
     tag = version;
-    hash = "sha256-HKKjiW++FwjdorqquSCIdi1InE6KbMbFKZFYHBxzg8Q=";
+    hash = "sha256-Pv5tEDL11brc/n3TuFcad9kTr7Jb/Bt7JFb29HuX/28=";
   };
 
-  patches = [
-    # https://github.com/balta2ar/brotab/pull/102
-    (fetchpatch {
-      name = "remove-unnecessary-pip-import.patch";
-      url = "https://github.com/balta2ar/brotab/commit/825cd48f255c911aabbfb495f6b8fc73f27d3fe5.patch";
-      hash = "sha256-IN28AOLPKPUc3KkxIGFMpZNNXA1+O12NxS+Hl4KMXbg=";
-    })
-  ];
-
   build-system = with python3Packages; [
     setuptools
   ];
@@ -34,6 +24,7 @@ python3Packages.buildPythonApplication rec {
     flask
     psutil
     requests
+    werkzeug
     setuptools
   ];
 
@@ -41,6 +32,8 @@ python3Packages.buildPythonApplication rec {
     "flask"
     "psutil"
     "requests"
+    "werkzeug"
+    "setuptools"
   ];
 
   postInstall = ''
@@ -50,6 +43,8 @@ python3Packages.buildPythonApplication rec {
     mv $out/config/firefox_mediator.json $out/lib/mozilla/native-messaging-hosts
     mkdir -p $out/etc/chromium/native-messaging-hosts
     mv $out/config/chromium_mediator.json $out/etc/chromium/native-messaging-hosts
+    mkdir -p $out/lib/albert
+    mv $out/config/Brotab.qss $out/lib/albert
     rmdir $out/config
   '';
 
