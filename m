From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ngn-k: LICENSE: symlink -> substituteInPlace
Date: Fri, 27 Nov 2026 17:33:21 +0000
Message-ID: <594272.patch.27ac0731eb24@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/27ac0731eb242df8df136f133707bd25b4bc45ea
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index b23c59a3802f..f97feeeea27e 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     for f in repl.k m.c;do
       substituteInPlace "$f" --replace-fail "/bin/sh" "${runtimeShell}"
     done
+    substituteInPlace repl.k --replace-fail '"LICENSE"' '"../share/ngn-k/LICENSE"'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
@@ -53,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 k.h "$dev/include/k.h"
     install -Dm644 LICENSE -t "$out/share/ngn-k"
     substituteInPlace "$out/bin/repl.k" --replace-fail "#!k" "#!$out/bin/k"
-    ln -s ../share/ngn-k/LICENSE "$out/bin/LICENSE"
     makeWrapper "$out/bin/repl.k" "$out/bin/k-repl"
     runHook postInstall
   '';
