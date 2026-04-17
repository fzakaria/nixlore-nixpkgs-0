From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/73] haskellPackages.range: 0.3.2.1 -> 0.3.2.2
Date: Fri, 17 Apr 2026 12:28:48 +0000
Message-ID: <510883.patch.586e37985a78@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/586e37985a783513e0bbd1b8e5e4888615b95570
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves infinite loop in doctests.
---
 .../haskell-modules/configuration-common.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ec3d44e7b334..e1afb8dd1688 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3121,6 +3121,18 @@ with haskellLib;
   # https://github.com/phadej/zinza/pull/28
   zinza = dontCheck super.zinza;
 
+  # doctests in 0.3.2.1 fail/infinitely loop
+  # https://github.com/robertmassaioli/range/issues/1
+  range = lib.pipe super.range [
+    (warnAfterVersion "0.3.2.1")
+    (overrideCabal {
+      version = "0.3.2.2";
+      sha256 = "sha256-BQ4WFCookJ8/kXk9mhzDaIWpun1X/gNk7bShs1vlWTg=";
+      editedCabalFile = null;
+      revision = null;
+    })
+  ];
+
   pdftotext = overrideCabal (drv: {
     jailbreak = true;
     postPatch = ''
