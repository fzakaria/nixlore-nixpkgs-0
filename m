From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] terminal-notifier: replace binary fetch with build
Date: Tue, 09 Jun 2026 03:36:31 +0000
Message-ID: <529756.patch.b532a44d9c62@nixpkgs.nixlore.dev>
In-Reply-To: <529756@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756/commits/b532a44d9c62b46d0ebde13fc403af0845b203db
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 26.4.1 we now get notified of x86_64 applications running under rosetta 2
Since this was built prior to apple silicon this triggers the warning. There
isn't really any reason why we couldn't build from source however
---
 pkgs/by-name/te/terminal-notifier/package.nix | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 9cca1d289092..b3e8e75e6d02 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -2,7 +2,9 @@
   stdenv,
   runtimeShell,
   lib,
-  fetchzip,
+  fetchFromGitHub,
+  ibtool,
+  xcbuildHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -10,18 +12,22 @@ stdenv.mkDerivation rec {
 
   version = "2.0.0";
 
-  src = fetchzip {
-    url = "https://github.com/alloy/terminal-notifier/releases/download/${version}/terminal-notifier-${version}.zip";
-    sha256 = "0gi54v92hi1fkryxlz3k5s5d8h0s66cc57ds0vbm1m1qk3z4xhb0";
-    stripRoot = false;
+  src = fetchFromGitHub {
+    owner = "julienXX";
+    repo = "terminal-notifier";
+    rev = version;
+    sha256 = "sha256-Hd9cI3R2nQK2deBb5CBYz4DTHAEcO4vzqtA5qZwa1Ao=";
   };
 
-  dontBuild = true;
+  nativeBuildInputs = [
+    ibtool
+    xcbuildHook
+  ];
 
   installPhase = ''
     mkdir -p $out/Applications
     mkdir -p $out/bin
-    cp -r terminal-notifier.app $out/Applications
+    cp -r Products/Release/terminal-notifier.app $out/Applications
     cat >$out/bin/terminal-notifier <<EOF
     #!${runtimeShell}
     cd $out/Applications/terminal-notifier.app
