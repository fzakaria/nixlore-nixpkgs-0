From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lichess-external-engine: move python3Packages in the package
Date: Sat, 07 Feb 2026 11:39:20 +0000
Message-ID: <487931.patch.e704c81a4b08@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/e704c81a4b08d26e12185e8e8762b34020d652a6
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-external-engine/package.nix | 7 +++----
 pkgs/top-level/all-packages.nix                     | 2 +-
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 36f2eae9e590..0b3f8d32082d 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  buildPythonApplication,
+  python3Packages,
   fetchFromGitHub,
-  requests,
 }:
 
-buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lichess-external-engine";
   version = "a6ef15a8e395eb609535857aabf18837ea7696cf";
   pyproject = false;
@@ -17,7 +16,7 @@ buildPythonApplication (finalAttrs: {
     sha256 = "18dwzrcvzycmgjsij3lyrih0n1824kv87bl3bl7f4zg9rr46ksci";
   };
 
-  dependencies = [
+  dependencies = with python3Packages; [
     requests
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48d88c5a63ff..c17e9a744688 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2455,7 +2455,7 @@ with pkgs;
 
   licensee = callPackage ../tools/package-management/licensee { };
 
-  lichess-external-engine = python3Packages.callPackage ../by-name/li/lichess-external-engine/package.nix { };
+  lichess-external-engine = callPackage ../by-name/li/lichess-external-engine/package.nix { };
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
