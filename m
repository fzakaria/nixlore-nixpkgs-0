From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bch: modernize
Date: Sat, 06 Jun 2026 08:42:06 +0000
Message-ID: <528716.patch.bbd7e87d3b1d@nixpkgs.nixlore.dev>
In-Reply-To: <528716@nixpkgs.nixlore.dev>
References: <528716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528716/commits/bbd7e87d3b1d811cc39bfcf34e1ca886ab39c94a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bch/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bch/default.nix b/pkgs/development/python-modules/bch/default.nix
index 9f39521f3327..c947beafd19b 100644
--- a/pkgs/development/python-modules/bch/default.nix
+++ b/pkgs/development/python-modules/bch/default.nix
@@ -9,16 +9,18 @@
   pyaml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bch";
   version = "1.2.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "hardwario";
     repo = "bch-control-tool";
-    rev = "v${version}";
-    sha256 = "/C+NbJ0RrWZ/scv/FiRBTh4h7u0xS4mHVDWQ0WwmlEY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/C+NbJ0RrWZ/scv/FiRBTh4h7u0xS4mHVDWQ0WwmlEY=";
   };
 
   build-system = [ setuptools ];
@@ -31,8 +33,8 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    sed -ri 's/@@VERSION@@/${version}/g' \
-      bch/cli.py setup.py
+    substituteInPlace bch/cli.py setup.py \
+      --replace-fail "@@VERSION@@" "${finalAttrs.version}"
   '';
 
   pythonImportsCheck = [ "bch" ];
@@ -45,4 +47,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cynerd ];
   };
-}
+})
