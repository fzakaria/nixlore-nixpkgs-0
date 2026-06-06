From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.baselines: modernize
Date: Sat, 06 Jun 2026 08:06:40 +0000
Message-ID: <528698.patch.f3de18104755@nixpkgs.nixlore.dev>
In-Reply-To: <528698@nixpkgs.nixlore.dev>
References: <528698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528698/commits/f3de18104755bec9584f6f836aa436122cff1d1a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baselines/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/baselines/default.nix b/pkgs/development/python-modules/baselines/default.nix
index 641add7e269d..38eb1e4b66cd 100644
--- a/pkgs/development/python-modules/baselines/default.nix
+++ b/pkgs/development/python-modules/baselines/default.nix
@@ -22,12 +22,14 @@ buildPythonPackage {
   version = "0.1.6"; # remember to manually adjust the rev
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "openai";
     repo = "baselines";
     # Unfortunately releases are not tagged. This commit bumps the version in setup.py
     rev = "2bca7901f51c88cdef3ca0666c6a87c454a4dbe8";
-    sha256 = "0j2ck7rsrcyny9qbmrw9aqvzfhv70nbign8iva2dsisa2x24gbcl";
+    hash = "sha256-lK1HRBdKR92E2hHZF5cFZ0P3N1aJ57pw8tazrPOZTEg=";
   };
 
   build-system = [ setuptools ];
@@ -58,6 +60,8 @@ buildPythonPackage {
 
   nativeCheckInputs = [ pytest ];
 
+  pythonImportsCheck = [ "baselines" ];
+
   meta = {
     description = "High-quality implementations of reinforcement learning algorithms";
     homepage = "https://github.com/openai/baselines";
