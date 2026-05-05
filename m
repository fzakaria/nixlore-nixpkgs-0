From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celery: remove pytest-xdist do to flaky test results
Date: Tue, 05 May 2026 12:24:34 +0000
Message-ID: <516843.patch.82ed798dba97@nixpkgs.nixlore.dev>
In-Reply-To: <516843@nixpkgs.nixlore.dev>
References: <516843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516843/commits/82ed798dba97586dfa01df4def79e6e4616bc1ec
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The celery test suite fails on high core system, this is likly do to
multiple tests creating or removing the test sqlite database file in
there respectiv cleanup step.

Fixes: #516582
---
 pkgs/development/python-modules/celery/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 288facb50e23..ad10bfb612cd 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -34,7 +34,6 @@
   pytest-celery,
   pytest-click,
   pytest-timeout,
-  pytest-xdist,
   pytestCheckHook,
   python-dateutil,
   python-memcached,
@@ -156,11 +155,6 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
     pytestCheckHook
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # Using `pytest-xdist` leads to incomplete tests which hang `pytestRemoveBytecode`
-    # under `sandbox=false` (the default on Darwin).
-    pytest-xdist
-  ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
