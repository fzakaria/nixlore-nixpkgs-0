From: "Cass Fridkin" <cass@swag.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 12 Jul 2026 00:39:51 +0000
Message-ID: <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913/commits/155c8dea99a81d5c65cd60c91550440a17be8f2f
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua and server Cabal flags are expected to be on by default. Assert
they actually made it into the built binary via a `pandoc --version`
check in postInstall, so a future toolchain change can't silently drop
them without failing the build.

https://github.com/NixOS/nixpkgs/issues/540900

Co-authored-by: Lukas Epple <sternenseemann@systemli.org>
Assisted-by: Claude Code <noreply@anthropic.com>
---
 pkgs/development/haskell-modules/configuration-nix.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 870f2fac7cf2..399297c71260 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -404,6 +404,13 @@ builtins.intersectAttrs super {
     postInstall = ''
       ${drv.postInstall or ""}
       ln -s "''${!outputBin}/bin/pandoc" "''${!outputBin}/bin/pandoc-server"
+    ''
+    # Assert the lua and server features are enabled by default
+    # c.f. https://github.com/NixOS/nixpkgs/issues/540900
+    # FIXME: overrideCabal does not allow configuring installCheckPhase, so use postInstall
+    + lib.optionalString canExecute ''
+      "''${!outputBin}/bin/pandoc" --version | grep -qF '+lua'
+      "''${!outputBin}/bin/pandoc" --version | grep -qF '+server'
     '';
   }) super.pandoc-cli;
 
