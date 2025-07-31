From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.conduit-concurrent-map: drop workaround for GHC < 9.10.3
Date: Thu, 31 Jul 2025 11:30:29 +0000
Message-ID: <429820.patch.2f47e09e0dff@nixpkgs.nixlore.dev>
In-Reply-To: <429820@nixpkgs.nixlore.dev>
References: <429820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429820/commits/2f47e09e0dffc7b03f63861dba68e97ebaf4ad9e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bdbb1a312cd8..796d4ba4e60c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -942,11 +942,6 @@ with haskellLib;
   CLI = dontCheck super.CLI; # Upstream has no issue tracker.
   command-qq = dontCheck super.command-qq; # http://hydra.cryp.to/build/499042/log/raw
   conduit-connection = dontCheck super.conduit-connection;
-  conduit-concurrent-map = super.conduit-concurrent-map.override {
-    # say has test failures with GHC 9.10.2: https://github.com/fpco/say/issues/5
-    # Since say is only a test dependency of conduit-concurrent-map, the latter's output is unaffected.
-    say = dontCheck super.say;
-  };
   craftwerk = dontCheck super.craftwerk;
   crc = dontCheck super.crc; # https://github.com/MichaelXavier/crc/issues/2
   damnpacket = dontCheck super.damnpacket; # http://hydra.cryp.to/build/496923/log
