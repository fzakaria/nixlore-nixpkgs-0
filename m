From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] sbt: put ncurses on PATH instead of propagating it
Date: Fri, 14 Aug 2026 21:11:59 +0000
Message-ID: <552788.patch.e2b08cee63b8@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/e2b08cee63b8cddc997d7e5a9abaa5576a895650
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out/bin held bare symlinks and nothing set PATH, so propagating ncurses
never got infocmp to a running sbt; it only pushed ncurses-dev into the
build environment of everything that depends on sbt. The native client is
what wants infocmp, so a wrapper is where it belongs.

Dropping the propagation does mean ncurses no longer reaches the
environment of anything that takes sbt as an input, `nix-shell -p sbt`
included.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 6b673fede851..c65ba7b47008 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   jre,
   autoPatchelfHook,
+  makeWrapper,
   zlib,
   ncurses,
 }:
@@ -39,27 +40,30 @@ stdenv.mkDerivation (finalAttrs: {
       echo -java-home ${jre.home} >>conf/sbtopts
     '';
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     stdenv.cc.cc # libstdc++.so.6
     zlib
   ];
 
-  propagatedBuildInputs = [
-    # for infocmp
-    ncurses
-  ];
-
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/sbt $out/bin
     cp -ra . $out/share/sbt
-    ln -sT ../share/sbt/bin/sbt $out/bin/sbt
+
+    # The native client shells out to infocmp; a wrapper is what actually puts
+    # it on the PATH of a running sbt.
+    makeWrapper $out/share/sbt/bin/sbt $out/bin/sbt \
+      --prefix PATH : ${lib.makeBinPath [ ncurses ]}
   ''
   + lib.optionalString (nativeClient != null) ''
-    ln -sT ../share/sbt/bin/${nativeClient} $out/bin/sbtn
+    makeWrapper $out/share/sbt/bin/${nativeClient} $out/bin/sbtn \
+      --prefix PATH : ${lib.makeBinPath [ ncurses ]}
   ''
   + ''
     runHook postInstall
