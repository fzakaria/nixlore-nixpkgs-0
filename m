From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eden: pin httplib input
Date: Thu, 12 Feb 2026 09:28:49 +0000
Message-ID: <489735.patch.12c5a31da8d2@nixpkgs.nixlore.dev>
In-Reply-To: <489735@nixpkgs.nixlore.dev>
References: <489735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489735/commits/12c5a31da8d2e744d54315f92ef3e18d46d876f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 1566a8a4d7bc..6335c7d44f28 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -10,7 +10,7 @@
   cubeb,
   enet,
   fetchFromGitea,
-  fetchpatch,
+  fetchFromGitHub,
   fetchurl,
   ffmpeg-headless,
   fmt,
@@ -54,6 +54,20 @@ let
   };
 
   nx_tzdb = callPackage ./nx_tzdb.nix { };
+
+  # eden broken by latest httplib version bump
+  # upstream likely not interested in fixes, actively looking to remove the dependency (https://git.eden-emu.dev/eden-emu/eden/issues/4194)
+  # pin httplib for now, hopefully can entirely drop in next eden release
+  httplib' = httplib.overrideAttrs (finalAttrs: {
+    version = "0.30.2";
+
+    src = fetchFromGitHub {
+      owner = "yhirose";
+      repo = "cpp-httplib";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-psVyn14QHMXG/x9SOOiR7ZBt8dHqa2A/w92WQQDukKM=";
+    };
+  });
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -91,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     frozen-containers
     gamemode
-    httplib
+    httplib'
     kdePackages.quazip
     libopus
     libusb1
