From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nominal-streaming: delete the unused rust package
Date: Wed, 21 Jan 2026 15:38:32 +0000
Message-ID: <482317.patch.0d95983fded0@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/0d95983fded0506d972a735c151b33cd2683a745
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nominal-streaming/package.nix | 38 -------------------
 .../nominal-streaming/default.nix             |  7 ++--
 pkgs/top-level/python-packages.nix            |  3 +-
 3 files changed, 5 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/no/nominal-streaming/package.nix

diff --git a/pkgs/by-name/no/nominal-streaming/package.nix b/pkgs/by-name/no/nominal-streaming/package.nix
deleted file mode 100644
index 2c5ed97678bd..000000000000
--- a/pkgs/by-name/no/nominal-streaming/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  # fetchCrate,
-  fetchFromGitHub,
-  pkg-config,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "nominal-streaming";
-  version = "0.7.8";
-
-  # src = fetchCrate {
-  #   inherit pname version;
-  #   hash = "sha256-kjucdE044iAxZsqOqJls7LY3h8sRcXkQ7pIXvQ4WlbU=";
-  # };
-  src = fetchFromGitHub {
-    owner = "nominal-io";
-    repo = "nominal-streaming";
-    rev = "v${version}";
-    hash = "sha256-cg0xtdKbSOdrJVdHr2bVwcmTrRvEHHjh3U8VFGIL688=";
-  };
-
-  cargoHash = "sha256-1GQtkvE2VU6Dzm4ApnVbRI1F9M7kllIe7LMM07CU8f0=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [ ];
-
-  meta = {
-    description = "Rust library for streaming data into Nominal Core";
-    homepage = "https://github.com/nominal-io/nominal-streaming";
-    license = lib.licenses.unfree;
-    platforms = with lib.platforms; linux ++ darwin ++ windows;
-    maintainers = with lib.maintainers; [ alkasm ];
-  };
-}
diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
index 6c746b83dc5b..edd48239fbb0 100644
--- a/pkgs/development/python-modules/nominal-streaming/default.nix
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -61,14 +61,15 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  # propagatedBuildInputs = [ nominal-streaming ];
-
   pythonImportsCheck = [ "nominal_streaming" ];
 
   meta = {
     description = "Generated conjure client for the Nominal API";
     homepage = "https://pypi.org/project/nominal-streaming/";
-    maintainers = with lib.maintainers; [ alkasm ];
+    maintainers = with lib.maintainers; [
+      alkasm
+      watwea
+    ];
     license = lib.licenses.unfree;
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d234e6eeb5df..b5c662b90c26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10960,8 +10960,7 @@ self: super: with self; {
 
   nominal-api-protos = callPackage ../development/python-modules/nominal-api-protos { };
 
-  # python bindings for nominal-streaming (rust package)
-  nominal-streaming-py = callPackage ../development/python-modules/nominal-streaming { };
+  nominal-streaming = callPackage ../development/python-modules/nominal-streaming { };
 
   nominatim-api = callPackage ../by-name/no/nominatim/nominatim-api.nix { };
 
