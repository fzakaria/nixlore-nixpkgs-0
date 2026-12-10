From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.secretspec: fix native library dependency
Date: Thu, 10 Dec 2026 11:33:33 +0000
Message-ID: <600298.patch.fd13182a7ec0@nixpkgs.nixlore.dev>
In-Reply-To: <600298@nixpkgs.nixlore.dev>
References: <600298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600298/commits/fd13182a7ec0a270e594f9969c23ff1f309325f5
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
