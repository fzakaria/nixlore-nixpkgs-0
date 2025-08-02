From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamPackages.steam-fhsenv-without-steam: drop broken alias
Date: Sat, 02 Aug 2025 19:31:11 +0000
Message-ID: <430449.patch.a41daaf983d2@nixpkgs.nixlore.dev>
In-Reply-To: <430449@nixpkgs.nixlore.dev>
References: <430449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430449/commits/a41daaf983d201473bdd7e4d59068e8edef2aa46
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `steamPackages.steam-fhsenv-without-steam` refers
to already deleted top-level attribute and fails:

    $ nix build --no-link -f. steamPackages.steam-fhsenv-without-steam
    error:
       … in the left operand of the update (//) operator
         at lib/derivations.nix:253:9:
          252|     in
          253|     drv // mapAttrs (_: lib.warn msg) drvToWrap;
             |         ^
          254| }

       error: undefined variable 'steam-fhsenv-without-steam'
       at pkgs/top-level/aliases.nix:1913:161:
         1912|     steam-fhsenv-small = lib.warnOnInstantiate "`steamPackages.steam-fhsenv-small` has been moved to top level as `steam`; there is no longer a -small variant" steam;
         1913|     steam-fhsenv-without-steam = lib.warnOnInstantiate "`steamPackages.steam-fhsenv-without-steam` has been moved to top level as `steam-fhsenv-without-steam`" steam-fhsenv-without-steam;
             |                                                                                                                                                                 ^
         1914|     steam-runtime = throw "`steamPackages.steam-runtime` has been removed, as it's no longer supported or necessary";
---
 pkgs/top-level/aliases.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 49ad0f76df1c..eb16c933f6e8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1910,7 +1910,6 @@ mapAliases {
     steam = lib.warnOnInstantiate "`steamPackages.steam` has been moved to top level as `steam-unwrapped`" steam-unwrapped;
     steam-fhsenv = lib.warnOnInstantiate "`steamPackages.steam-fhsenv` has been moved to top level as `steam`" steam;
     steam-fhsenv-small = lib.warnOnInstantiate "`steamPackages.steam-fhsenv-small` has been moved to top level as `steam`; there is no longer a -small variant" steam;
-    steam-fhsenv-without-steam = lib.warnOnInstantiate "`steamPackages.steam-fhsenv-without-steam` has been moved to top level as `steam-fhsenv-without-steam`" steam-fhsenv-without-steam;
     steam-runtime = throw "`steamPackages.steam-runtime` has been removed, as it's no longer supported or necessary";
     steam-runtime-wrapped = throw "`steamPackages.steam-runtime-wrapped` has been removed, as it's no longer supported or necessary";
     steamcmd = lib.warnOnInstantiate "`steamPackages.steamcmd` has been moved to top level as `steamcmd`" steamcmd;
