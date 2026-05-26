From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghost-complete: 0.9.1 -> 0.16.0
Date: Tue, 26 May 2026 06:40:28 +0000
Message-ID: <524333.patch.65fa2676d24e@nixpkgs.nixlore.dev>
In-Reply-To: <524333@nixpkgs.nixlore.dev>
References: <524333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524333/commits/65fa2676d24e00bd694875b8d1d5723cbaa028c6
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghost-complete/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghost-complete/package.nix b/pkgs/by-name/gh/ghost-complete/package.nix
index 6dc779457419..8e21d5edc8e4 100644
--- a/pkgs/by-name/gh/ghost-complete/package.nix
+++ b/pkgs/by-name/gh/ghost-complete/package.nix
@@ -8,18 +8,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ghost-complete";
-  version = "0.9.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "StanMarek";
     repo = "ghost-complete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fsGrhQK28YFksI2pNiZ6fI6KjZOXxXxrhWjxOmBNk08=";
+    hash = "sha256-SL0PRGppuiglP/BStlvc//6dn2lP472lLfhz3Hq7ZVw=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-kiYdMczvnauhu/2ryO0NcK3PAI1P+xmYV8nRrIWaEB8=";
+  # Upstream hardcodes `-fuse-ld=/usr/bin/ld` for darwin targets, which the
+  # Nix clang wrapper rejects ("invalid linker name"). Drop the flag and let
+  # the wrapper pick the right linker.
+  postPatch = ''
+    substituteInPlace .cargo/config.toml \
+      --replace-fail '"-C", "link-arg=-fuse-ld=/usr/bin/ld",' ""
+  '';
+
+  cargoHash = "sha256-F568kxHWcbBQuAwUpkT1AwAr/u486/k094wVmB9SiqY=";
 
   cargoBuildFlags = [ "--package=ghost-complete" ];
 
