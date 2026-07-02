From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mace-torch: set CI env variable to skip intensive tests
Date: Thu, 02 Jul 2026 07:06:26 +0000
Message-ID: <537701.patch.a38469dce1bb@nixpkgs.nixlore.dev>
In-Reply-To: <537701@nixpkgs.nixlore.dev>
References: <537701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537701/commits/a38469dce1bb49c787d8a0ddc8d4b33f40b403c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mace-torch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mace-torch/default.nix b/pkgs/development/python-modules/mace-torch/default.nix
index 4ed39d479782..10f928d168f8 100644
--- a/pkgs/development/python-modules/mace-torch/default.nix
+++ b/pkgs/development/python-modules/mace-torch/default.nix
@@ -50,6 +50,11 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  env = {
+    # Skip the most intensive tests
+    CI = true;
+  };
+
   pythonRelaxDeps = [
     "e3nn"
   ];
