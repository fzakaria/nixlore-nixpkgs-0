From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.async-generator: convert to finalAttrs
Date: Wed, 03 Jun 2026 14:54:33 +0000
Message-ID: <527599.patch.550beb89a7d1@nixpkgs.nixlore.dev>
In-Reply-To: <527599@nixpkgs.nixlore.dev>
References: <527599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527599/commits/550beb89a7d15c31de27e33b0da5dda5f90e8cf9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-generator/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/async-generator/default.nix b/pkgs/development/python-modules/async-generator/default.nix
index b1c42aedacc3..b66a57bff0c1 100644
--- a/pkgs/development/python-modules/async-generator/default.nix
+++ b/pkgs/development/python-modules/async-generator/default.nix
@@ -7,14 +7,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "async-generator";
   version = "1.10";
   pyproject = true;
 
   src = fetchPypi {
     pname = "async_generator";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-brs9EGwSkgqq5CzLb3h+9e79zdFm6j1ij6hHar5xIUQ=";
   };
 
@@ -35,4 +35,4 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
