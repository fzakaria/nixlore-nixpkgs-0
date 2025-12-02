From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] voicevox-core: 0.16.1 -> 0.16.2
Date: Tue, 02 Dec 2025 12:31:14 +0000
Message-ID: <467103.patch.ca6637ecc875@nixpkgs.nixlore.dev>
In-Reply-To: <467103@nixpkgs.nixlore.dev>
References: <467103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467103/commits/ca6637ecc875b3be6922be290f7104d5d98e984e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c49eaa8933f3bed56452f430a106bf47cec49814)
---
 pkgs/by-name/vo/voicevox-core/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
index e1183989addd..10e99f0c29d8 100644
--- a/pkgs/by-name/vo/voicevox-core/package.nix
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -6,7 +6,9 @@
   rustPlatform,
   fetchFromGitHub,
   cmake,
+  pkg-config,
   python3,
+  openssl,
 }:
 
 let
@@ -19,17 +21,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voicevox-core";
-  version = "0.16.1";
-  modelVersion = "0.16.0";
+  version = "0.16.2";
+  modelVersion = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "VOICEVOX";
     repo = "voicevox_core";
     tag = finalAttrs.version;
-    hash = "sha256-LCczOvU4NzHXoHp3QN5TzJkr1oSJP+V8JYQHLH0ObWQ=";
+    hash = "sha256-aRy9x6IzFDwL4HjhCW705LpkZ13/SJ25h45XbbXciy0=";
   };
 
-  cargoHash = "sha256-VQSIR120aDxZAlELXP/pJp2P+29aJ/EFjmqn4Unax58=";
+  cargoHash = "sha256-8udiXUZGn3ZT7RvmZd/F5tLsCKi5QLPG3pzv7LFyLvQ=";
 
   postPatch = ''
     cp -r --no-preserve=all ${openjtalk-src} ./openjtalk
@@ -46,7 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # setting this to anything disables trying to download onnxruntime
   env.ORT_LIB_LOCATION = "dummy";
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
 
   doCheck = false;
 
@@ -60,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       owner = "VOICEVOX";
       repo = "voicevox_vvm";
       tag = finalAttrs.modelVersion;
-      hash = "sha256-c8tTiNsXkSnEFYUtL+Q3ApZRasJVSKSBjsdsJ8wpJ+A=";
+      hash = "sha256-OY+xuvNjgmH/bxhL61XJZ3JVOxyec6kifkoGD4eN7HA=";
     };
 
     nativeBuildInputs = [ python3 ];
