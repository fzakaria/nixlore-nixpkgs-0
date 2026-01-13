From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.acunetix: drop
Date: Tue, 13 Jan 2026 01:22:44 +0000
Message-ID: <479543.patch.051fa41f9075@nixpkgs.nixlore.dev>
In-Reply-To: <479543@nixpkgs.nixlore.dev>
References: <479543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479543/commits/051fa41f9075736a466779c5c7d0f814040e6f3c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/acunetix/default.nix       | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/acunetix/default.nix

diff --git a/pkgs/development/python-modules/acunetix/default.nix b/pkgs/development/python-modules/acunetix/default.nix
deleted file mode 100644
index 9d72f39efe37..000000000000
--- a/pkgs/development/python-modules/acunetix/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  aiofiles,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-}:
-
-buildPythonPackage {
-  pname = "acunetix";
-  version = "0.0.7";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "hikariatama";
-    repo = "acunetix";
-    # https://github.com/hikariatama/acunetix/issues/1
-    rev = "67584746731b9f7abd1cf10ff8161eb3085800ce";
-    hash = "sha256-ycdCz8CNSP0USxv657jf6Vz4iF//reCeO2tG+und86A=";
-  };
-
-  propagatedBuildInputs = [
-    aiofiles
-    requests
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "acunetix" ];
-
-  meta = {
-    description = "Acunetix Web Vulnerability Scanner SDK for Python";
-    homepage = "https://github.com/hikariatama/acunetix";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0378e92e1de0..4af4c7353212 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -58,6 +58,7 @@ mapAliases {
 
   # keep-sorted start case=no numeric=yes
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
+  acunetix = throw "'acunetix' has been removed because upstream was archived and no other packages depend on it"; # added 2026-01-13
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   amazon_kclpy = throw "'amazon_kclpy' has been renamed to/replaced by 'amazon-kclpy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2bbbc404c6b..880e2f56da44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -61,8 +61,6 @@ self: super: with self; {
 
   actron-neo-api = callPackage ../development/python-modules/actron-neo-api { };
 
-  acunetix = callPackage ../development/python-modules/acunetix { };
-
   adafruit-board-toolkit = callPackage ../development/python-modules/adafruit-board-toolkit { };
 
   adafruit-io = callPackage ../development/python-modules/adafruit-io { };
