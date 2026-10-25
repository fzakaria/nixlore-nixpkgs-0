From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-monty: fix system libs
Date: Sun, 25 Oct 2026 15:05:33 +0000
Message-ID: <578843.patch.25de9d7148af@nixpkgs.nixlore.dev>
In-Reply-To: <578843@nixpkgs.nixlore.dev>
References: <578843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578843/commits/25de9d7148af2361d6e57e0f536bdcee3e0c200c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/python-modules/pydantic-monty/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                         | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
index 8ac44051cf43..48d23051d3fa 100644
--- a/pkgs/development/python-modules/pydantic-monty/default.nix
+++ b/pkgs/development/python-modules/pydantic-monty/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  zstd,
+  pkg-config,
   pytestCheckHook,
   rustPlatform,
 
@@ -33,10 +35,13 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ typing-extensions ];
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [ zstd ];
+
   maturinBuildFlags = [
     "-m"
     "crates/monty-python/Cargo.toml"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 378a677b40eb..1b009d94bb8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14873,7 +14873,9 @@ self: super: with self; {
 
   pydantic-graph = callPackage ../development/python-modules/pydantic-graph { };
 
-  pydantic-monty = callPackage ../development/python-modules/pydantic-monty { };
+  pydantic-monty = callPackage ../development/python-modules/pydantic-monty {
+    inherit (pkgs) zstd;
+  };
 
   pydantic-scim = callPackage ../development/python-modules/pydantic-scim { };
 
