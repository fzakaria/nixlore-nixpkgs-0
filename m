From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/61] python3Packages.mlx: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:27 +0000
Message-ID: <447364.patch.e2f070607421@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/e2f070607421f89eb89b095a3e8faf5a75e3f25d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 1816bc34f7ed..9aec1b175c76 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -12,7 +12,7 @@
   cmake,
 
   # buildInputs
-  apple-sdk_14,
+  apple-sdk,
   fmt,
   nanobind,
   nlohmann_json,
@@ -48,7 +48,7 @@ let
 
     patches = [
       (replaceVars ./darwin-build-fixes.patch {
-        sdkVersion = apple-sdk_14.version;
+        sdkVersion = apple-sdk.version;
       })
     ];
 
@@ -95,7 +95,6 @@ let
     ];
 
     buildInputs = [
-      apple-sdk_14
       fmt
       gguf-tools
       nanobind
