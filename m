From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-deprecated: 1.3.1.20251101 -> 1.3.1.20260520
Date: Wed, 10 Jun 2026 20:33:09 +0000
Message-ID: <530505.patch.1f69a29f9f3e@nixpkgs.nixlore.dev>
In-Reply-To: <530505@nixpkgs.nixlore.dev>
References: <530505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530505/commits/1f69a29f9f3e15fd366f2384d4e2a4be1a18bc16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-deprecated/default.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-deprecated/default.nix b/pkgs/development/python-modules/types-deprecated/default.nix
index b9d6243a8657..0fe1c6d398fc 100644
--- a/pkgs/development/python-modules/types-deprecated/default.nix
+++ b/pkgs/development/python-modules/types-deprecated/default.nix
@@ -7,15 +7,21 @@
 
 buildPythonPackage rec {
   pname = "types-deprecated";
-  version = "1.3.1.20251101";
+  version = "1.3.1.20260520";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_deprecated";
     inherit version;
-    hash = "sha256-8ALSZrcyAfRuxvxxLB8BYGfsbLRDV1Wc21DIawEJUac=";
+    hash = "sha256-TQ2eVSFDLZzogWn7i3k7RdcNjozBp+zVpEZau/g8mrQ=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=82.0.1" "setuptools" \
+      --replace-fail "'deprecated-stubs' =" "'*' ="
+  '';
+
   build-system = [ setuptools ];
 
   # Modules has no tests
