From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.extensions: put executable in bin output
Date: Sun, 03 Aug 2025 11:22:16 +0000
Message-ID: <430606.patch.75b67672296c@nixpkgs.nixlore.dev>
In-Reply-To: <430606@nixpkgs.nixlore.dev>
References: <430606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430606/commits/75b67672296c21d44fd3fdfc48a467539bbd7e00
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
