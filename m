From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] python3Packages.datashader: ignore pytest deprecation warning that triggers an error
Date: Thu, 17 Sep 2026 21:42:21 +0000
Message-ID: <564353.patch.40205324a5ef@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/40205324a5ef5dc58bf29a22dc4f879075062ee1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datashader/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 74c5e8f9c24e..37a7f7fdcf24 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -22,7 +22,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "datashader";
   version = "0.19.1";
   pyproject = true;
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "holoviz";
     repo = "datashader";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-jP6e7YmLyg3wd8QQZ4Vzr7vRFsRmttjIrEgIFqd6+hQ=";
   };
 
@@ -54,6 +54,10 @@ buildPythonPackage rec {
     xarray
   ];
 
+  pytestFlags = [
+    "-W ignore::pytest.PytestRemovedIn10Warning"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
@@ -71,11 +75,11 @@ buildPythonPackage rec {
     description = "Data visualization toolchain based on aggregating into a grid";
     mainProgram = "datashader";
     homepage = "https://datashader.org";
-    changelog = "https://github.com/holoviz/datashader/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/holoviz/datashader/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       nickcao
       locnide
     ];
   };
-}
+})
