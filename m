From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.albumentations_1: init at 1.4.24
Date: Sun, 27 Jul 2025 14:26:01 +0000
Message-ID: <428847.patch.3948dd31eb53@nixpkgs.nixlore.dev>
In-Reply-To: <428847@nixpkgs.nixlore.dev>
References: <428847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428847/commits/3948dd31eb534aad8ee508277b6af4d32e3a3851
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/albumentations/default.nix | 37 ++++++++++++++-----
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index b5df0a8a36dd..ca26f8cee864 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -27,22 +27,39 @@
   scikit-image,
   scikit-learn,
   torchvision,
+
+  # arguments
+  version2 ? true
 }:
 
-buildPythonPackage rec {
+let
+  versions = if version2 then rec {
+    version = "2.0.8";
+    src = fetchFromGitHub {
+      owner = "albumentations-team";
+      repo = "albumentations";
+      tag = version;
+      hash = "sha256-8vUipdkIelRtKwMw63oUBDN/GUI0gegMGQaqDyXAOTQ=";
+    };
+  } else rec {
+    version = "1.4.24";
+ 
+    src = fetchFromGitHub {
+      owner = "albumentations-team";
+      repo = "albumentations";
+      tag = version;
+      hash = "sha256-2bZSuVECfJiAJRwVd0G93bjDdWlyVOpqf3AazQXTiJw=";
+    };
+  };
+in
+
+buildPythonPackage {
   pname = "albumentations";
-  version = "2.0.8";
+  inherit (versions) version src;
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
-  src = fetchFromGitHub {
-    owner = "albumentations-team";
-    repo = "albumentations";
-    tag = version;
-    hash = "sha256-8vUipdkIelRtKwMw63oUBDN/GUI0gegMGQaqDyXAOTQ=";
-  };
-
   postPatch = ''
     substituteInPlace albumentations/__init__.py \
       --replace-fail 'os.getenv("NO_ALBUMENTATIONS_UPDATE", "")' 'os.getenv("NO_ALBUMENTATIONS_UPDATE", "1")'
@@ -89,7 +106,7 @@ buildPythonPackage rec {
   meta = {
     description = "Fast image augmentation library and easy to use wrapper around other libraries";
     homepage = "https://github.com/albumentations-team/albumentations";
-    changelog = "https://github.com/albumentations-team/albumentations/releases/tag/${src.tag}";
+    changelog = "https://github.com/albumentations-team/albumentations/releases/tag/${versions.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d3c984bebaf..c73967fd82d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -573,6 +573,7 @@ self: super: with self; {
   albucore = callPackage ../development/python-modules/albucore { };
 
   albumentations = callPackage ../development/python-modules/albumentations { };
+  albumentations_1 = callPackage ../development/python-modules/albumentations { version2 = false; };
 
   ale-py = callPackage ../development/python-modules/ale-py { };
 
