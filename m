From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.beets: add doCheck argument for easier overriding
Date: Fri, 17 Jul 2026 11:14:41 +0000
Message-ID: <542915.patch.ce95e82d193d@nixpkgs.nixlore.dev>
In-Reply-To: <542915@nixpkgs.nixlore.dev>
References: <542915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542915/commits/ce95e82d193db33d28ed8ab32ed5d1bf30052695
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfc90edeb19d8292ac22609781e5506fb4d79880)
---
 pkgs/development/python-modules/beets/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index ad080aa13a81..01e71f2c2117 100644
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
