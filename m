From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Wed, 17 Jun 2026 17:29:36 +0000
Message-ID: <532737.patch.88605c7d38ae@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737/commits/88605c7d38ae5fa4daeca8e3ad3ea92bf2478ec0
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents them from being built as dependencies of the wrapped
neovim derivation even when withPython or withRuby are set to false.
---
 pkgs/applications/editors/neovim/wrapper.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 71b7066367de..2dab96538176 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -302,7 +302,7 @@ let
           lib.concatStringsSep ";" [
             (genProviderCommand "node" finalAttrs.withNodeJs "${neovim-node-client}/bin/neovim-node-host")
             (genProviderCommand "perl" finalAttrs.withPerl "${perlEnv}/bin/perl")
-            (genProviderCommand "ruby" finalAttrs.withRuby "${finalAttrs.rubyEnv}/bin/neovim-ruby-host")
+            (genProviderCommand "ruby" finalAttrs.withRuby "${rubyEnv}/bin/neovim-ruby-host")
             (genProviderCommand "python3" finalAttrs.withPython3 "${hostPython3}/bin/nvim-python3")
           ];
 
@@ -361,7 +361,6 @@ let
           providerLuaRc
           packpathDirs
           ;
-        inherit python3Env rubyEnv;
         inherit wrapperArgs generatedWrapperArgs;
 
         runtimeDeps =
@@ -463,7 +462,9 @@ let
           initRc = neovimRcContent';
 
           tests = callPackage ./tests { };
-        };
+        }
+        // (lib.optionalAttrs finalAttrs.withPython3 { inherit python3Env; })
+        // (lib.optionalAttrs finalAttrs.withRuby { inherit rubyEnv; });
 
         meta = {
           inherit (neovim-unwrapped.meta)
