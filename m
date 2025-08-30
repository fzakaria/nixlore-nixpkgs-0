From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniserve: fix uploads
Date: Sat, 30 Aug 2025 10:58:05 +0000
Message-ID: <438584.patch.844b154b6e2f@nixpkgs.nixlore.dev>
In-Reply-To: <438584@nixpkgs.nixlore.dev>
References: <438584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438584/commits/844b154b6e2f08dd54d582f773a14fda5e22f9e9
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last release broke uploading files in miniserve.
Backport upstream patch to fix uploads.
---
 pkgs/by-name/mi/miniserve/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mi/miniserve/package.nix b/pkgs/by-name/mi/miniserve/package.nix
index 4340e9280fb6..a7928033bb1c 100644
--- a/pkgs/by-name/mi/miniserve/package.nix
+++ b/pkgs/by-name/mi/miniserve/package.nix
@@ -10,6 +10,7 @@
   curl,
   versionCheckHook,
   nix-update-script,
+  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +24,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-sSCS5jHhu0PBF/R3YqbR9krZghNNa2cPkLkK8kvWWd4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "upload.patch";
+      url = "https://github.com/svenstaro/miniserve/commit/d41ade0d79e2c175515701350f763dd461c55964.patch";
+      hash = "sha256-2xQPcJFjlvrCeobuDXm+eVZzDsKoQoZL7OXEJxncX5k=";
+    })
+  ];
+
   cargoHash = "sha256-Gb1k4sd2/OV1GskFZBn7EapZTlhb9LK19lJHVP7uCK0=";
 
   nativeBuildInputs = [
