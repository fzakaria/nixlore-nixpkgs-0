From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] sbt: only install sbtn where upstream ships one
Date: Fri, 14 Aug 2026 21:11:57 +0000
Message-ID: <552788.patch.373738857751@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/3737388577512dd61c5d34cb74f87a366195f4c4
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The if-chain fell through to the x86_64 client for every platform that was
neither darwin nor aarch64, so i686, armv7l, armv6l, powerpc64le and
riscv64 got a binary for the wrong architecture. Nothing failed:
autoPatchelfHook skips files whose architecture differs from the target,
so the build succeeded and shipped an sbtn that cannot run.

sbt itself is unaffected on those platforms, being a shell script and a
jar, so the client is simply left out where upstream has none.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 432e32e793a8..59e9fd5cc419 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -8,6 +8,18 @@
   ncurses,
 }:
 
+let
+  # sbt itself is a shell script plus a jar and runs wherever the jre does; only
+  # the optional native thin client is architecture-specific, and upstream ships
+  # one for these systems alone.
+  nativeClients = {
+    aarch64-darwin = "sbtn-universal-apple-darwin";
+    aarch64-linux = "sbtn-aarch64-pc-linux";
+    x86_64-linux = "sbtn-x86_64-pc-linux";
+  };
+
+  nativeClient = nativeClients.${stdenv.hostPlatform.system} or null;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
   version = "2.0.6";
@@ -45,15 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/sbt $out/bin
     cp -ra . $out/share/sbt
     ln -sT ../share/sbt/bin/sbt $out/bin/sbt
-    ln -sT ../share/sbt/bin/sbtn-${
-      if (stdenv.hostPlatform.isDarwin) then
-        "universal-apple-darwin"
-      else if (stdenv.hostPlatform.isAarch64) then
-        "aarch64-pc-linux"
-      else
-        "x86_64-pc-linux"
-    } $out/bin/sbtn
-
+  ''
+  + lib.optionalString (nativeClient != null) ''
+    ln -sT ../share/sbt/bin/${nativeClient} $out/bin/sbtn
+  ''
+  + ''
     runHook postInstall
   '';
 
