From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install-tools: remove broken passthru test
Date: Thu, 19 Feb 2026 09:48:46 +0000
Message-ID: <492030.patch.4da9a3f61a28@nixpkgs.nixlore.dev>
In-Reply-To: <492030@nixpkgs.nixlore.dev>
References: <492030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492030/commits/4da9a3f61a2858e9c17e5c402ba621da64edbfd4
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-install-tools.passthru.tests.nixos-install-help was broken from
0c601b12bf4e (nixos/manual: translate manpages to mdoc, 2023-01-29),
apparently without anyone particularly noticing or caring until it was
fixed in bdd34aca82cd (nixos-install-tools: fix nixos-install-help test,
2026-03-20).  All it's supposed to do is check that `nixos-install
--help` and `nixos-generate-config --help` produce vaguely sensible
output, and those are the sorts of failures I'd expect to be spotted
very quickly anyway.

This is clearly a fragile and low-value test, so remove it.
---
 .../ni/nixos-install-tools/package.nix        | 29 +------------------
 1 file changed, 1 insertion(+), 28 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install-tools/package.nix b/pkgs/by-name/ni/nixos-install-tools/package.nix
index 98588f4abc54..b29450b61d05 100644
--- a/pkgs/by-name/ni/nixos-install-tools/package.nix
+++ b/pkgs/by-name/ni/nixos-install-tools/package.nix
@@ -1,14 +1,12 @@
 {
   buildEnv,
   lib,
-  man,
   nixos,
   # TODO: replace indirect self-reference by proper self-reference
   #       https://github.com/NixOS/nixpkgs/pull/119942
   nixos-install-tools,
   nixos-install,
   nixos-enter,
-  runCommand,
   nixosTests,
   binlore,
 }:
@@ -41,32 +39,7 @@ in
     platforms = lib.platforms.linux;
   };
 
-  passthru.tests = {
-    nixos-tests = lib.recurseIntoAttrs nixosTests.installer;
-    nixos-install-help =
-      runCommand "test-nixos-install-help"
-        {
-          nativeBuildInputs = [
-            man
-            nixos-install-tools
-          ];
-          meta.description = ''
-            Make sure that --help works. It's somewhat non-trivial because it
-            requires man.
-          '';
-        }
-        ''
-          nixos-install --help | grep -F "System Manager's Manual"
-          nixos-install --help | grep -F 'configuration.nix'
-          nixos-generate-config --help | grep -F "System Manager's Manual"
-          nixos-generate-config --help | grep -F 'hardware-configuration.nix'
-
-          # FIXME: Tries to call unshare, which it must not do for --help
-          # nixos-enter --help | grep -F 'NixOS Reference Pages'
-
-          touch $out
-        '';
-  };
+  passthru.tests = lib.recurseIntoAttrs nixosTests.installer;
 
   # no documented flags show signs of exec; skim of source suggests
   # it's just --help execing man
