From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.grisette: skip ttest frequently timing out
Date: Fri, 13 Mar 2026 20:21:12 +0000
Message-ID: <499664.patch.658a1fab8863@nixpkgs.nixlore.dev>
In-Reply-To: <499664@nixpkgs.nixlore.dev>
References: <499664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499664/commits/658a1fab88637a920af07ea926b1b77b2340f803
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Succeeds locally. test-framework does allow increasing the timeout,
but I'd rather not increase the already long build time.
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 49df704d51de..29bea3c3dc6f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1054,6 +1054,14 @@ with haskellLib;
   webdriver-angular = dontCheck super.webdriver-angular;
   xsd = dontCheck super.xsd;
 
+  # Test in question times out on Hydra builders.
+  grisette = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "-t"
+      "!mrgAsum/semantics"
+    ];
+  }) super.grisette;
+
   # Allow template-haskell 2.22
   # https://github.com/well-typed/ixset-typed/pull/23
   ixset-typed =
