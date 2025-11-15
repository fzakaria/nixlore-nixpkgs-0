From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: default JDK dependency to jdk25
Date: Sat, 15 Nov 2025 20:57:03 +0000
Message-ID: <462041.patch.43ae889e9c2f@nixpkgs.nixlore.dev>
In-Reply-To: <462041@nixpkgs.nixlore.dev>
References: <462041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462041/commits/43ae889e9c2fcd6ef1a667140ffa093e7074750c
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JDK 25 JEP 512 offers a huge improvement for JBang scripts, this commit
will make jdk25 available by default, but still allow overrides using
`jbangJdk` when users want to use a different JDK.
---
 pkgs/by-name/jb/jbang/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index 501f3dbc8503..c45b138cdb48 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -2,7 +2,9 @@
   stdenv,
   lib,
   fetchzip,
-  jdk,
+  pkgs,
+  jbangJdk ? jdk25,
+  jdk25,
   makeWrapper,
   coreutils,
   curl,
@@ -24,12 +26,12 @@ stdenv.mkDerivation rec {
     rm bin/jbang.{cmd,ps1}
     cp -r . $out
     wrapProgram $out/bin/jbang \
-      --set JAVA_HOME ${jdk} \
+      --set JAVA_HOME ${jbangJdk} \
       --prefix PATH ${
         lib.makeBinPath [
           (placeholder "out")
           coreutils
-          jdk
+          jbangJdk
           curl
         ]
       }
