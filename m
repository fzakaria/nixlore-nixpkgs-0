From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] zf: 0.10.2 -> 0.10.3
Date: Tue, 07 Oct 2025 17:42:58 +0000
Message-ID: <449581.patch.0f4a445ee3e2@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/0f4a445ee3e259dd2874b100b0c86dd30a843cdc
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zf/deps.nix    | 46 ++++++++--------------------------
 pkgs/by-name/zf/zf/package.nix | 11 +++++---
 2 files changed, 18 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/zf/zf/deps.nix b/pkgs/by-name/zf/zf/deps.nix
index 7eeea9754d85..0d406800b5c5 100644
--- a/pkgs/by-name/zf/zf/deps.nix
+++ b/pkgs/by-name/zf/zf/deps.nix
@@ -8,49 +8,25 @@
 
 linkFarm "zig-packages" [
   {
-    name = "122055beff332830a391e9895c044d33b15ea21063779557024b46169fb1984c6e40";
-    path = fetchzip {
-      url = "https://codeberg.org/atman/zg/archive/v0.13.2.tar.gz";
-      hash = "sha256-4yLDdyQwPvglNzcRxlWbptjjOb0fsLv8jg/jFUp/uAU=";
-    };
-  }
-  {
-    name = "12207b7a5b538ffb7fb18f954ae17d2f8490b6e3778a9e30564ad82c58ee8da52361";
-    path = fetchgit {
-      url = "https://github.com/mitchellh/libxev";
-      rev = "f6a672a78436d8efee1aa847a43a900ad773618b";
-      hash = "sha256-NCRu+2UixKsm+tJMQiPyzAYL/kiKn4HFbJq3wpTF34Q=";
-    };
-  }
-  {
-    name = "1220a55aedabdd10578d0c514719ea39ae1bc6d7ed990f508dc100db7f0ccf391437";
+    name = "vaxis-0.5.1-BWNV_BMgCQDXdZzABeY4F_xwgE7nHFtYEP07KgEwJWo8";
     path = fetchgit {
-      url = "https://github.com/Cloudef/zig-aio";
-      rev = "b5a407344379508466c5dcbe4c74438a6166e2ca";
-      hash = "sha256-OvM4CA2w9v2XpjAV26CjsLIWOILOQm89xaEwitYpciw=";
+      url = "https://github.com/rockorager/libvaxis";
+      rev = "6eb16bb4190dc074dafaf4f0ce7dadd50e81192a";
+      hash = "sha256-5c+TjmiH4071lKI+U8SIJ0M+4ezzcAtLI2ZSfZYdXSA=";
     };
   }
   {
-    name = "1220da4cab188b7b0e351de67626ca0dcadceddd16ca5997cfb578697f0525a59dac";
-    path = fetchgit {
-      url = "https://github.com/marlersoft/zigwin32.git";
-      rev = "4a78e716ae6496f52d9ddaf4fda2c4bb692631cd";
-      hash = "sha256-/XvkZPxoq2oeEWREX0dDLdVro4NsCBsMHWKcytaD4Rg=";
-    };
-  }
-  {
-    name = "1220dd654ef941fc76fd96f9ec6adadf83f69b9887a0d3f4ee5ac0a1a3e11be35cf5";
-    path = fetchgit {
-      url = "https://github.com/zigimg/zigimg";
-      rev = "3a667bdb3d7f0955a5a51c8468eac83210c1439e";
-      hash = "sha256-oLf3YH3yeg4ikVO/GahMCDRMTU31AHkfSnF4rt7xTKo=";
+    name = "zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9";
+    path = fetchzip {
+      url = "https://codeberg.org/chaten/zg/archive/749197a3f9d25e211615960c02380a3d659b20f9.tar.gz";
+      hash = "sha256-wzGMfN9Qa3bQRK50p12pdxsSBEVtp2K0gFQFJm7wYMo=";
     };
   }
   {
-    name = "1220de23a3240e503397ea579de4fd85db422f537e10036ef74717c50164475813ce";
+    name = "zigimg-0.1.0-8_eo2vHnEwCIVW34Q14Ec-xUlzIoVg86-7FU2ypPtxms";
     path = fetchzip {
-      url = "https://github.com/rockorager/libvaxis/archive/refs/tags/v0.5.1.tar.gz";
-      hash = "sha256-F0PSs2k2XzC1J/UTyBetuBdXvIm/6jDWtSLATpnp+QY=";
+      url = "https://github.com/ivanstepanovftw/zigimg/archive/d7b7ab0ba0899643831ef042bd73289510b39906.tar.gz";
+      hash = "sha256-vkcTloGX+vRw7e6GYJLO9eocYaEOYjXYE0dT7jscZ4A=";
     };
   }
 ]
diff --git a/pkgs/by-name/zf/zf/package.nix b/pkgs/by-name/zf/zf/package.nix
index a00562a3f938..202df2e85a35 100644
--- a/pkgs/by-name/zf/zf/package.nix
+++ b/pkgs/by-name/zf/zf/package.nix
@@ -4,24 +4,27 @@
   fetchFromGitHub,
   installShellFiles,
   testers,
-  zig_0_13,
+  zig_0_15,
   callPackage,
 }:
 
+let
+  zig = zig_0_15;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zf";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "natecraddock";
     repo = "zf";
     tag = finalAttrs.version;
-    hash = "sha256-Rsl8gAfVMeF5CLyPSrtzdgSCvEwPnBwHT4BOF9JQYYo=";
+    hash = "sha256-RHGck3cZx9hzh+z5BexO3k9thda73qSq5ugy0Ouh2QI=";
   };
 
   nativeBuildInputs = [
     installShellFiles
-    zig_0_13.hook
+    zig.hook
   ];
 
   postPatch = ''
