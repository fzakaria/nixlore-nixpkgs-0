From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.zope-event: 5.0 -> 6.0
Date: Tue, 18 Nov 2025 01:09:56 +0000
Message-ID: <462746.patch.ac89335d939b@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/ac89335d939b4f657e1f64a1e723f0da2e8144c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.event/compare/5.0...6.0

Changelog: https://github.com/zopefoundation/zope.event/blob/6.0/CHANGES.rst
---
 pkgs/development/python-modules/zope-event/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-event/default.nix b/pkgs/development/python-modules/zope-event/default.nix
index ee9ea2639f02..61c26a939355 100644
--- a/pkgs/development/python-modules/zope-event/default.nix
+++ b/pkgs/development/python-modules/zope-event/default.nix
@@ -8,16 +8,21 @@
 
 buildPythonPackage rec {
   pname = "zope-event";
-  version = "5.0";
+  version = "6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.event";
     tag = version;
-    hash = "sha256-85jXSrploTcskdOBI84KGGf9Bno41ZTtT/TrbgmTxiA=";
+    hash = "sha256-1ZdhJwxzYsMT2s+z4MLR71cLFzIEmwE0KFilwg7BQ1E=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools ==" "setuptools >="
+  '';
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "zope.event" ];
