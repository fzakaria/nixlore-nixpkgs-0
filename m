From: "Vinay Mehta" <vinay@doss.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: 0.9.0 -> 0.9.1
Date: Fri, 18 Sep 2026 17:54:22 +0000
Message-ID: <564667.patch.2a975ca5ed95@nixpkgs.nixlore.dev>
In-Reply-To: <564667@nixpkgs.nixlore.dev>
References: <564667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564667/commits/2a975ca5ed959038ccbc433b3b11057f0f83c156
X-GitHub-Login: vimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now requires Zig 0.16.0 to build the vendored libghostty-vt,
so switch from zig_0_15 to zig_0_16.

Changelog: https://github.com/herdrdev/herdr/releases/tag/v0.9.1
---
 pkgs/by-name/he/herdr/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index ffa14d0eb74a..04ef0b24bfac 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  zig_0_15,
+  zig_0_16,
   installAgentSkills,
   installShellFiles,
   cctools,
@@ -13,7 +13,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr";
-  version = "0.9.0";
+  version = "0.9.1";
 
   __structuredAttrs = true;
 
@@ -21,20 +21,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "herdrdev";
     repo = "herdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SUYF4bbaYwNgoe498VoCUzuLPcjBLQXR0o0DWjjoSnI=";
+    hash = "sha256-N6+kprfWRyh0AkAiopkGsNXUGGORyPVFHEaDHCpGQs8=";
   };
 
-  cargoHash = "sha256-CW/SF/cAPDv47gS5B7XbVZEE6LC9F1a2I1TLTJ4AWdw=";
+  cargoHash = "sha256-1VAmsDE3zeU0wMVQKleQcd/zq8/k/oor8tasrsRQfeY=";
 
-  zigDeps = zig_0_15.fetchDeps {
+  zigDeps = zig_0_16.fetchDeps {
     inherit (finalAttrs) pname version;
     src = "${finalAttrs.src}/vendor/libghostty-vt";
     fetchAll = true;
-    hash = "sha256-PnM+hZIlLyQwK8vJgd/Bhjt1lNIz06T8FahwliRmMrY=";
+    hash = "sha256-Cy0DdSvce+fhOFIfxHMQGF2b2j16UkS27UpGbfC42XI=";
   };
 
   nativeBuildInputs = [
-    zig_0_15.hook
+    zig_0_16
     installAgentSkills
     installShellFiles
   ]
