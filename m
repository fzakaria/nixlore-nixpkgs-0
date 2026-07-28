From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moonshine: 0.13.5 -> 0.15.0
Date: Tue, 28 Jul 2026 02:59:55 +0000
Message-ID: <546531.patch.466161e8da5e@nixpkgs.nixlore.dev>
In-Reply-To: <546531@nixpkgs.nixlore.dev>
References: <546531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546531/commits/466161e8da5e2daac65802068a02bdbcd8782062
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/moonshine/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index c0d792c09e22..cb8300a51719 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -23,25 +23,25 @@ let
   inputtino-src = fetchFromGitHub {
     owner = "games-on-whales";
     repo = "inputtino";
-    rev = "f4ce2b0df536ef309e9ff318f75b460f7097d7c1";
-    hash = "sha256-mAAXbIK7aNSLyN7OZX9YeesMvT6OZmT9uAx0md6pyRM=";
+    rev = "d28ec79eb63324e68d73a7de22bcb5ff0a6f6bf8";
+    hash = "sha256-xzDsJggQVX5e1twwNvqw5hDXei6OMYA4s5zU4zfp/H0=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.13.5";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DwRUVMAm4fSqZu6jECeasiRpnwBt7thWkXzztNRIjcs=";
+    hash = "sha256-TvL3s738wooQwZfBKyCqp0V8qcYFtJL98tsxlSX8fLM=";
   };
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  cargoHash = "sha256-M/VNPnccqK3koa0TeMd+tml79O7BKLxHmrGcGPemGhI=";
+  cargoHash = "sha256-PAC8PcGOXxFNN8Eeiik4JrXeH2H+YcqRaBpJVtUoZ44=";
 
   # Build Moonshine binary and Vulkan layer
   cargoBuildFlags = [
@@ -88,6 +88,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # udev rules for input
     install -Dm644 dist/60-moonshine.rules "$out/lib/udev/rules.d/60-moonshine.rules"
+
+    # polkit rule for sleep inhibitor
+    install -Dm644 dist/50-moonshine-inhibit-sleep.rules \
+      "$out/share/polkit-1/rules.d/50-moonshine-inhibit-sleep.rules"
   '';
 
   postFixup = ''
