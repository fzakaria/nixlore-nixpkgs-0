From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python3Packages.eth-utils: 5.1.0 -> 5.3.0
Date: Sun, 20 Jul 2025 09:38:46 +0000
Message-ID: <426863.patch.1c90d71c2815@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/1c90d71c2815cea4c4542f371312eb438e7ab6ee
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-utils/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index 3e4f1f7aa114..78a10d9a4c3d 100644
--- a/pkgs/development/python-modules/eth-utils/default.nix
+++ b/pkgs/development/python-modules/eth-utils/default.nix
@@ -9,6 +9,7 @@
   eth-typing,
   cytoolz,
   toolz,
+  pydantic,
   # nativeCheckInputs
   hypothesis,
   mypy,
@@ -17,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "eth-utils";
-  version = "5.1.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-utils";
     tag = "v${version}";
-    hash = "sha256-uPzg1gUEsulQL2u22R/REHWx1ZtbMxvcXf6UgWqkDF4=";
+    hash = "sha256-VWNQyLfOEQTusdNHO/8/fWyGVFVwr1Cg1IfyNMSsfGQ=";
   };
 
   build-system = [ setuptools ];
@@ -40,6 +41,7 @@ buildPythonPackage rec {
     hypothesis
     mypy
     pytestCheckHook
+    pydantic
   ]
   ++ eth-hash.optional-dependencies.pycryptodome;
 
