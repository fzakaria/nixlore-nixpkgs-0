From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] ngn-k: install only executables into bin
Date: Fri, 27 Nov 2026 17:33:22 +0000
Message-ID: <594272.patch.9dcf690a75b8@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/9dcf690a75b88963306a2c31357827b1c6cc0f18
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install repl.k directly as bin/k-repl instead of shipping bin/repl.k plus
a bash wrapper. repl.k resolves LICENSE relative to the k binary (argv 0)
and only loads its command docs when its own basename (argv 1) matches,
so point both at the installed names with substituteInPlace on the
installed file. The upstream test suite still runs on unmodified source.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ng/ngn-k/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index f97feeeea27e..0ce094500514 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  makeWrapper,
   runtimeShell,
   runCommand,
   util-linux,
@@ -19,14 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rUMi+VetQc139PjbFJXlSkmYEuK5wtM6LpQ/f1tcB1s=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
   postPatch = ''
     # don't use hardcoded /bin/sh
     for f in repl.k m.c;do
       substituteInPlace "$f" --replace-fail "/bin/sh" "${runtimeShell}"
     done
-    substituteInPlace repl.k --replace-fail '"LICENSE"' '"../share/ngn-k/LICENSE"'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
@@ -49,12 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     install -Dm755 k "$out/bin/k"
-    install -Dm755 repl.k "$out/bin/repl.k"
+    install -Dm755 repl.k "$out/bin/k-repl"
     install -Dm755 libk.so "$lib/lib/libk.so"
     install -Dm644 k.h "$dev/include/k.h"
     install -Dm644 LICENSE -t "$out/share/ngn-k"
-    substituteInPlace "$out/bin/repl.k" --replace-fail "#!k" "#!$out/bin/k"
-    makeWrapper "$out/bin/repl.k" "$out/bin/k-repl"
+    substituteInPlace "$out/bin/k-repl" \
+      --replace-fail "#!k" "#!$out/bin/k" \
+      --replace-fail '"LICENSE"' '"../share/ngn-k/LICENSE"' \
+      --replace-fail '"repl.k"~basename' '"k-repl"~basename'
     runHook postInstall
   '';
 
