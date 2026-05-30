From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixfmt: add `meta.changelog`
Date: Sat, 30 May 2026 23:04:10 +0000
Message-ID: <526158.patch.dededefefa26@nixpkgs.nixlore.dev>
In-Reply-To: <526158@nixpkgs.nixlore.dev>
References: <526158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526158/commits/dededefefa26bd3ebb20ab5b0c3676d19687b5d5
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixfmt/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixfmt/package.nix b/pkgs/by-name/ni/nixfmt/package.nix
index ebd16230063c..c12ec5d2ed4f 100644
--- a/pkgs/by-name/ni/nixfmt/package.nix
+++ b/pkgs/by-name/ni/nixfmt/package.nix
@@ -8,9 +8,10 @@
 let
   inherit (haskell.lib.compose) overrideCabal justStaticExecutables;
 
-  cabalOverrides = {
+  cabalOverrides = drv: {
     passthru.updateScript = ./update.sh;
     teams = [ lib.teams.formatter ];
+    changelog = "https://github.com/NixOS/nixfmt/releases/tag/v${drv.version}";
   };
 
   # haskellPackages.mkDerivation and haskell.lib.compose.overrideCabal
