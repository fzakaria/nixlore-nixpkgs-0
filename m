From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ngn-k: LICENSE: symlink -> substituteInPlace
Date: Sat, 06 Jun 2026 19:07:58 +0000
Message-ID: <528907.patch.edc6fa00c6c7@nixpkgs.nixlore.dev>
In-Reply-To: <528907@nixpkgs.nixlore.dev>
References: <528907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528907/commits/edc6fa00c6c7394f401693b89f30d88cb3b64f55
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index 58d987457a4a..005ed7ac208f 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     for f in repl.k m.c;do
       substituteInPlace "$f" --replace-fail "/bin/sh" "${runtimeShell}"
     done
+    substituteInPlace repl.k --replace-fail '"LICENSE"' '"../share/ngn-k/LICENSE"'
   '';
 
   makeFlags = [ "-e" ];
@@ -51,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 k.h "$dev/include/k.h"
     install -Dm644 LICENSE -t "$out/share/ngn-k"
     substituteInPlace "$out/bin/repl.k" --replace-fail "#!k" "#!$out/bin/k"
-    ln -s ../share/ngn-k/LICENSE "$out/bin/LICENSE"
     makeWrapper "$out/bin/repl.k" "$out/bin/k-repl"
     runHook postInstall
   '';
