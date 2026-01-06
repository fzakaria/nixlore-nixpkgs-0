From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atopile: fix build with pygls v2
Date: Tue, 06 Jan 2026 09:58:01 +0000
Message-ID: <477400.patch.4eec23626fdc@nixpkgs.nixlore.dev>
In-Reply-To: <477400@nixpkgs.nixlore.dev>
References: <477400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477400/commits/4eec23626fdc0aef0bfa3b2c92749f09494506e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index 84740274334a..29efa818ec59 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   cmake,
   ninja,
@@ -75,6 +76,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-SB6D1738t3kQJI+V9ClVsByHm6BsLl078N/wDAHJE6E=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "migrate-to-pygls-v2.patch";
+      url = "https://github.com/atopile/atopile/pull/1533.patch";
+      hash = "sha256-yyRtYFwwcwliz38l7WkzT+zvi+uxWzHdZ06cl8q09Ec=";
+    })
+  ];
+
   build-system = [
     hatchling
     scikit-build-core
