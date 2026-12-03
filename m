From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cosmic-greeter: remove obsolete dependencies
Date: Thu, 03 Dec 2026 15:20:58 +0000
Message-ID: <597085.patch.057c438554ca@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/057c438554ca0e3558364952d9b2cfe309b8bae9
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove: `cosmic-randr`, `orca` from `buildInputs`, they are only
needed as wrappers.

Part of: #508830
---
 pkgs/by-name/co/cosmic-greeter/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
index cb6c4687ed5c..f5be97ab608b 100644
--- a/pkgs/by-name/co/cosmic-greeter/package.nix
+++ b/pkgs/by-name/co/cosmic-greeter/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   rustPlatform,
   libcosmicAppHook,
-  cmake,
   just,
   cosmic-randr,
   dav1d,
@@ -58,18 +57,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
-    cmake
     just
     libcosmicAppHook
   ];
 
   buildInputs = [
-    cosmic-randr
     dav1d
     libinput
     linux-pam
     udev
-    orca
   ];
 
   dontUseJustBuild = true;
