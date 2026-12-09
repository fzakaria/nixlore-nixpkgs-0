From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.secretspec: fix native library dependency
Date: Wed, 09 Dec 2026 11:05:30 +0000
Message-ID: <599783.patch.b702fee942f6@nixpkgs.nixlore.dev>
In-Reply-To: <599783@nixpkgs.nixlore.dev>
References: <599783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599783/commits/b702fee942f6c7ee58ea0e5f5d2f8a39a0d26553
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209110530.VIMyLpuxjoIozwinAd6CxqXYjHMBlL_FMOrH69GiYNQ@z>

https://github.com/NixOS/nixpkgs/pull/599783

Assisted-by: Codex (GPT-6)
---
 .../haskell-modules/configuration-nix.nix     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b606179c1604..4dcb5139f938 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -546,6 +546,30 @@ builtins.intersectAttrs super {
     ];
   }) super.esqueleto-postgis;
 
+  secretspec = overrideCabal (drv: {
+    # cabal2nix selects the CLI for extra-libraries: secretspec.
+    librarySystemDepends = [ ];
+    libraryPkgconfigDepends = [ pkgs.libsecretspec ];
+    configureFlags = (drv.configureFlags or [ ]) ++ [ "-fuse-pkg-config" ];
+
+    preCheck =
+      let
+        testSource = pkgs.fetchFromGitHub {
+          owner = "cachix";
+          repo = "secretspec";
+          tag = "v${drv.version}";
+          hash = "sha256-ECk5iqtTnXzitbf8XMMNKZQ7MnbvcSAGd1IZImojWPA=";
+        };
+      in
+      (drv.preCheck or "")
+      + ''
+        # The Hackage tarball omits the conformance fixtures.
+        export HOME="$TMPDIR"
+        mkdir -p ../conformance
+        ln -s ${testSource}/conformance/fixtures ../conformance/fixtures
+      '';
+  }) super.secretspec;
+
   shelly = overrideCabal (drv: {
     # /usr/bin/env is unavailable in the sandbox
     preCheck = drv.preCheck or "" + ''
