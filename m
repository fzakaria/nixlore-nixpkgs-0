From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.essentials: fix build
Date: Sat, 30 Aug 2025 01:48:48 +0000
Message-ID: <438472.patch.485644162524@nixpkgs.nixlore.dev>
In-Reply-To: <438472@nixpkgs.nixlore.dev>
References: <438472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438472/commits/485644162524d2b6e0c93bc774ce1750d342a6d6
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/essentials/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
index 9854a018afae..8e56431ef390 100644
--- a/pkgs/development/python-modules/essentials/default.nix
+++ b/pkgs/development/python-modules/essentials/default.nix
@@ -1,7 +1,9 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
+  pydantic,
+  pytest-asyncio,
   pytestCheckHook,
   stdenv,
   lib,
@@ -18,9 +20,13 @@ buildPythonPackage rec {
     hash = "sha256-wOZ0y6sAPEy2MgcwmM9SjnULe6oWlVuNeC7Zl070CK4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ hatchling ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pydantic
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # time.sleep(0.01) can be up to 0.05s on darwin
