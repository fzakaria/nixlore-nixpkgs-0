From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qmplay2: pin vulkan-headers dependency to specific version
Date: Wed, 06 Aug 2025 09:55:07 +0000
Message-ID: <431405.patch.839adf42dfea@nixpkgs.nixlore.dev>
In-Reply-To: <431405@nixpkgs.nixlore.dev>
References: <431405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431405/commits/839adf42dfea5e944f28868d867307dfd1079f40
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents compilation issues with QmVk library, as it is hardcoded for a specific version of Vulkan-Headers (the package repo uses 1.3.277). I chose version 1.3.300 as it is the latest version that doesn't cause build failures due to changes in the Vulkan SDK that are incompatible with QmVk.

Additionally, version control will help with debugging potential problems that may arise from future updates.
---
 pkgs/by-name/qm/qmplay2/package.nix |  5 ++++-
 pkgs/by-name/qm/qmplay2/sources.nix | 16 ++++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index d5e1985bc0d0..5ce404e93cbc 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -29,6 +29,9 @@
 
 let
   sources = callPackage ./sources.nix { };
+  vulkan-headers-qmplay2 = vulkan-headers.overrideAttrs (oldAttrs: {
+    inherit (sources.vulkan-headers-qmplay2) version src;
+  });
 in
 assert lib.elem qtVersion [
   "5"
@@ -68,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libva
     libxcb
     taglib
-    vulkan-headers
+    vulkan-headers-qmplay2
     vulkan-tools
   ]
   ++ lib.optionals (qtVersion == "6") [
diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index 0e1ce2b25c9e..636563586a9d 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -17,6 +17,22 @@
     in
     self;
 
+  vulkan-headers-qmplay2 =
+    let
+      self = {
+        pname = "vulkan-headers";
+        version = "1.3.300";
+
+        src = fetchFromGitHub {
+          owner = "KhronosGroup";
+          repo = "Vulkan-Headers";
+          tag = "v${self.version}";
+          hash = "sha256-6J+6yvbEQXLY+Wkf1pWKtUAZGbe5Tc01uVh3Wqmk2+8=";
+        };
+      };
+    in
+    self;
+
   qmvk = {
     pname = "qmvk";
     version = "0-unstable-2025-06-05";
