From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatty: only wrap with PURPLE_PLUGIN_PATH if plugins are set
Date: Sat, 10 Oct 2026 12:45:00 +0000
Message-ID: <572475.patch.c0bc2c11b119@nixpkgs.nixlore.dev>
In-Reply-To: <572475@nixpkgs.nixlore.dev>
References: <572475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572475/commits/c0bc2c11b11995f6b79bda84378e2faba650e923
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the build fails as it really doesn't like the empty string
returned by (pidgin.makePluginPath):

> <stdin>:68:6: error: #error --prefix PURPLE_PLUGIN_PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:

Check for this case, and only wrap if we actually have plugins
configured (and not just pass an empty list).
---
 pkgs/by-name/ch/chatty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatty/package.nix b/pkgs/by-name/ch/chatty/package.nix
index ef4893c0edb4..dcc9275913ae 100644
--- a/pkgs/by-name/ch/chatty/package.nix
+++ b/pkgs/by-name/ch/chatty/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ];
 
-  preFixup = ''
+  preFixup = lib.optionalString (plugins != [ ]) ''
     gappsWrapperArgs+=(
       --prefix PURPLE_PLUGIN_PATH : ${lib.escapeShellArg (pidgin.makePluginPath plugins)}
       ${lib.concatMapStringsSep " " (p: p.wrapArgs or "") plugins}
