From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcscliteWithPolkit: mark as broken on darwin
Date: Mon, 21 Jul 2025 16:45:35 +0000
Message-ID: <427194.patch.4b4abe2fa59c@nixpkgs.nixlore.dev>
In-Reply-To: <427194@nixpkgs.nixlore.dev>
References: <427194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427194/commits/4b4abe2fa59c665b3fba14f6ff2d5ac2872d08c6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enable polkit, which requires dbus, which is not enabled for
darwin. This fails eval with the triggered assert and can't be caught
without hacks in CI. `meta.broken` can be caught nicely, so using that
instead.
---
 pkgs/by-name/pc/pcsclite/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index 4fd0d974e94d..b90cedf109b1 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -23,9 +23,6 @@
   polkitSupport ? false,
 }:
 
-assert polkitSupport -> dbusSupport;
-assert systemdSupport -> dbusSupport;
-
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
   version = "2.3.0";
@@ -132,5 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.anthonyroussel ];
     pkgConfigModules = [ "libpcsclite" ];
     platforms = lib.platforms.unix;
+    broken = !(polkitSupport -> dbusSupport) || !(systemdSupport -> dbusSupport);
   };
 })
