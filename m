From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] syncthingtray: 2.1.2 -> 2.1.7
Date: Wed, 30 Sep 2026 15:20:54 +0000
Message-ID: <568701.patch.3616f3afa3e5@nixpkgs.nixlore.dev>
In-Reply-To: <568701@nixpkgs.nixlore.dev>
References: <568701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568701/commits/3616f3afa3e5f0f1c6aad839870d6ea08b57be4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Martchus/syncthingtray/compare/v2.1.2...v2.1.7
---
 pkgs/by-name/sy/syncthingtray/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 43b82684ef26..9fe5d0439d1a 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   kdePackages,
   cpp-utilities,
   boost,
@@ -27,16 +28,24 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.1.2";
+  version = "2.1.7";
   pname = "syncthingtray";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "syncthingtray";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VU47ncrgY00LJTrM4GKMDbhtFtBrcTwakhNCbcucoFo=";
+    hash = "sha256-7yKK27EIzCwuKMPUmv9ekVSrexvKgFQOA3LlrP/9+w4=";
   };
 
+  patches = [
+    # https://github.com/Martchus/syncthingtray/issues/463
+    (fetchpatch {
+      url = "https://github.com/Martchus/syncthingtray/commit/cf2aa323f935041a55a8852a19a63968c832f517.patch";
+      hash = "sha256-nE7+RB0Wk6NirljqaCSNPXBxmAvPLMBOzyT+Rl7OkBw=";
+    })
+  ];
+
   buildInputs = [
     kdePackages.qtbase
     kdePackages.qtsvg
