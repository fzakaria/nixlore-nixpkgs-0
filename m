From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-cli-zig: 0.3.5 -> 0.3.10
Date: Mon, 30 Nov 2026 05:05:17 +0000
Message-ID: <595383.patch.3a59a7facab9@nixpkgs.nixlore.dev>
In-Reply-To: <595383@nixpkgs.nixlore.dev>
References: <595383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595383/commits/3a59a7facab96e10364d48869d8da92ea7bd2c0d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-cli-zig/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fa/fast-cli-zig/package.nix b/pkgs/by-name/fa/fast-cli-zig/package.nix
index a245cc4ab911..3559b6d40b09 100644
--- a/pkgs/by-name/fa/fast-cli-zig/package.nix
+++ b/pkgs/by-name/fa/fast-cli-zig/package.nix
@@ -2,26 +2,30 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_15,
+  zig_0_16,
 }:
+
+let
+  zig = zig_0_16;
+in
 stdenv.mkDerivation (finalAttrs: {
   # fast-cli existed, was removed as noted in aliases.nix on 2025-11-17. Consider to rename this package after 1 to 2 releases of nixos
   pname = "fast-cli-zig";
-  version = "0.3.5";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "mikkelam";
     repo = "fast-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KKjxKQHiSYMaGCfX1+h6DQ809xHh9Yfv8B4PXvr3CwQ=";
+    hash = "sha256-lAf/se8XpRAdEMLz7EkGhUB2u1zcPknuIrVbu9O/67Q=";
   };
 
-  zigDeps = zig_0_15.fetchDeps {
+  zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-89ig8lO5Yb9qFlJ1yL3NDDfKeZDl/CeM6qFxT40eOf8=";
+    hash = "sha256-6DJn5XwbgqZvs+dUsp5fJLQQaaW3mA2L1PzKQTQQQgs=";
   };
 
-  nativeBuildInputs = [ zig_0_15.hook ];
+  nativeBuildInputs = [ zig ];
 
   postConfigure = ''
     ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
@@ -37,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dwt ];
     mainProgram = "fast-cli";
-    inherit (zig_0_15.meta) platforms;
+    inherit (zig.meta) platforms;
   };
 })
