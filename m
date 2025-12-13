From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.rio: 0.1.23.0 -> 0.1.24.0
Date: Sat, 13 Dec 2025 16:48:57 +0000
Message-ID: <470484.patch.98428479e908@nixpkgs.nixlore.dev>
In-Reply-To: <470484@nixpkgs.nixlore.dev>
References: <470484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470484/commits/98428479e908e484dc0da86a5c8f2e26af7ffdb2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/467614.
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a5fc4a4e3ed6..ecf6758cd53a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -482,6 +482,15 @@ with haskellLib;
     })
   ] super.lukko;
 
+  # We need https://github.com/commercialhaskell/rio/pull/271 which
+  # e.g. breaks stack https://github.com/commercialhaskell/stack/issues/6824
+  rio = overrideCabal {
+    version = "0.1.24.0";
+    sha256 = "sha256-yeMJDszBnrTowTSgGXI3xjXGILOt8xYyIdy53bFn2b8=";
+    revision = null;
+    editedCabalFile = null;
+  } super.rio;
+
   # Relax version constraints (network < 3.2, text < 2.1)
   # https://github.com/essandess/adblock2privoxy/pull/43
   adblock2privoxy = doJailbreak super.adblock2privoxy;
