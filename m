From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] haskell.packages.ghc910.apply-refact: don't try to build
Date: Thu, 31 Jul 2025 10:48:30 +0000
Message-ID: <429810.patch.cfcb09ad6229@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/cfcb09ad62290f1e449ba1fe56bebeabf96adb03
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index be0c60ea5573..6a5a0b61cf5b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -66,6 +66,9 @@ in
   unix = null;
   xhtml = null;
 
+  # “Unfortunately we are unable to support GHC 9.10.”
+  apply-refact = dontDistribute (markBroken super.apply-refact);
+
   #
   # Version upgrades
   #
