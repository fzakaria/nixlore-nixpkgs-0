From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.blinkstick: migrate to pyproject
Date: Sat, 06 Jun 2026 13:04:30 +0000
Message-ID: <528791.patch.9aab35911503@nixpkgs.nixlore.dev>
In-Reply-To: <528791@nixpkgs.nixlore.dev>
References: <528791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528791/commits/9aab35911503723284c25324107d1f72a31939bf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blinkstick/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
index e746ebdfda77..44f12a6d2fc1 100644
--- a/pkgs/development/python-modules/blinkstick/default.nix
+++ b/pkgs/development/python-modules/blinkstick/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pyusb,
 }:
 
 buildPythonPackage {
   pname = "blinkstick";
   version = "unstable-2023-05-04";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arvydas";
@@ -17,7 +18,9 @@ buildPythonPackage {
     hash = "sha256-9bc7TD/Ilc952ywLauFd0+3Lh64lQlYuDC1KG9eWDgs=";
   };
 
-  propagatedBuildInputs = [ pyusb ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyusb ];
 
   # Project has no tests
   doCheck = false;
