From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] haskellPackages.extensions: put executable in bin output
Date: Thu, 31 Jul 2025 10:48:35 +0000
Message-ID: <429810.patch.a3ae815d4b6d@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/a3ae815d4b6dedb4adb97b3923ddce7fdb2c1fee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e06ed946f481..4afffe3facd0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1785,6 +1785,9 @@ builtins.intersectAttrs super {
 
   xmobar = enableSeparateBinOutput super.xmobar;
 
+  # Combination of library and executable
+  extensions = enableSeparateBinOutput super.extensions;
+
   # These test cases access the network
   hpack = overrideCabal (drv: {
     testFlags = drv.testFlags or [ ] ++ [
