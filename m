From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ngn-k: use absolute path to tput in k-repl
Date: Fri, 27 Nov 2026 17:33:24 +0000
Message-ID: <594272.patch.96a74cee65b0@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/96a74cee65b0bc58ea9d4fafcd0d6f5afa617681
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repl.k runs `/usr/bin/env tput -S` to learn the terminal size before
formatting a result. Without tput on PATH the REPL silently stops
responding after the first expression. Point it at ncurses' tput so
k-repl works regardless of the caller's PATH, e.g. under `nix run`.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ng/ngn-k/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index f4d026e4e144..ce0d70cb3dd4 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromCodeberg,
   runtimeShell,
+  ncurses,
   runCommand,
   util-linux,
 }:
@@ -52,7 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace "$out/bin/k-repl" \
       --replace-fail "#!k" "#!$out/bin/k" \
       --replace-fail '"LICENSE"' '"../share/ngn-k/LICENSE"' \
-      --replace-fail '"repl.k"~basename' '"k-repl"~basename'
+      --replace-fail '"repl.k"~basename' '"k-repl"~basename' \
+      --replace-fail '"/usr/bin/env";"tput"' '"${lib.getExe' ncurses "tput"}"'
     runHook postInstall
   '';
 
