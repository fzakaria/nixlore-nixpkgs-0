From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.beets: add doCheck argument for easier overriding
Date: Tue, 14 Jul 2026 09:51:14 +0000
Message-ID: <541746.patch.dfc90edeb19d@nixpkgs.nixlore.dev>
In-Reply-To: <541746@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746/commits/dfc90edeb19d8292ac22609781e5506fb4d79880
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beets/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index f1662aeef83b..2543b9fdfdf3 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -88,6 +88,7 @@
   extraNativeBuildInputs ? [ ],
 
   # tests
+  doCheck ? true,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-factoryboy,
@@ -194,6 +195,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.finalPackage.passthru.plugins.wrapperBins;
 
+  inherit doCheck;
+
   __darwinAllowLocalNetworking = true;
 
   disabledTestPaths =
