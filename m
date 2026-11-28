From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.{pd777,gearcoleco}: move build hook comments
Date: Sat, 28 Nov 2026 05:07:04 +0000
Message-ID: <594453.patch.d42ee17d27d4@nixpkgs.nixlore.dev>
In-Reply-To: <594453@nixpkgs.nixlore.dev>
References: <594453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594453/commits/d42ee17d27d460dd91a069cf03ec3185802620ee
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix | 2 +-
 pkgs/by-name/li/libretroPackages/cores/pd777.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
index eb64d5dc243c..bd5cb14da151 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -22,8 +22,8 @@ mkLibretroCore (finalAttrs: {
 
   extraNativeBuildInputs = [ gitMinimal ];
 
+  # The libretro Makefile writes object files outside sourceRoot.
   postPatch = ''
-    # The libretro Makefile writes object files outside sourceRoot.
     chmod -R u+w ../../src ../shared/dependencies/miniz
   '';
 
diff --git a/pkgs/by-name/li/libretroPackages/cores/pd777.nix b/pkgs/by-name/li/libretroPackages/cores/pd777.nix
index 7fdd8f3a0215..0f0fc99d307b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pd777.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pd777.nix
@@ -19,8 +19,8 @@ mkLibretroCore {
 
   extraNativeBuildInputs = [ gitMinimal ];
 
+  # The libretro Makefile writes object files outside sourceRoot.
   postPatch = ''
-    # The libretro Makefile writes object files outside sourceRoot.
     chmod -R u+w ../core
   '';
 
