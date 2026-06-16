From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: track upstream GitHub repo
Date: Tue, 16 Jun 2026 22:42:41 +0000
Message-ID: <532483.patch.ca587dc34186@nixpkgs.nixlore.dev>
In-Reply-To: <532483@nixpkgs.nixlore.dev>
References: <532483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532483/commits/ca587dc3418614da3c6c843df1f96d47b2a8639e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously this package used fetchCrate.
---
 pkgs/by-name/fl/flux9s/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
index 921d9db9075c..27002b1ed129 100644
--- a/pkgs/by-name/fl/flux9s/package.nix
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchCrate,
+  fetchFromGitHub,
   lib,
   openssl,
   pkg-config,
@@ -11,9 +11,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flux9s";
   version = "0.10.2";
 
-  src = fetchCrate {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-a+kGFxhqeo8Na5T4IZkyhFyPqT6FvOLP3oiuJUuJIOY=";
+  src = fetchFromGitHub {
+    owner = "dgunzy";
+    repo = "flux9s";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pphw27LHz+TrU5QcUZZ7zS5k02AaFWBEEHsiV+I+05E=";
   };
 
   cargoHash = "sha256-M2UCpSwKVFGXACcYkxJ8TzRHYgTLqt29RBMMdRvHZv8=";
