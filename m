From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aranet4: fix test failing with bleak 1.1.0
Date: Tue, 23 Sep 2025 12:16:27 +0000
Message-ID: <445523.patch.5c3af5af31ea@nixpkgs.nixlore.dev>
In-Reply-To: <445523@nixpkgs.nixlore.dev>
References: <445523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445523/commits/5c3af5af31ea775d32fc180451f447b2b603ad29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aranet4/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/aranet4/default.nix b/pkgs/development/python-modules/aranet4/default.nix
index ecdc427138f7..95da1bb6ad8f 100644
--- a/pkgs/development/python-modules/aranet4/default.nix
+++ b/pkgs/development/python-modules/aranet4/default.nix
@@ -3,6 +3,7 @@
   bleak,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -23,6 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-/FBrP4aceIX9dcZmm+k13PSAPuK4SQenjWqOAFPSvL8=";
   };
 
+  patches = [
+    # https://github.com/Anrijs/Aranet4-Python/pull/62
+    (fetchpatch {
+      name = "fix-for-failing-test-with-bleak-1.1.0.patch";
+      url = "https://github.com/Anrijs/Aranet4-Python/pull/62/commits/0117633682050c77cd00ead1bce93375367d7a3c.patch";
+      hash = "sha256-S4Di6bKbapCpDdOIy4sSiG9dO7OZq5ixjjK+ux4EEp0=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
