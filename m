From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] dotnet/source/vmr.nix: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:38 +0000
Message-ID: <557896.patch.f10061fbb2d8@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f10061fbb2d866d9b39ce03b219420931b669ec5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/development/compilers/dotnet/source/vmr.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 06f1174a6fe5..d303c8a0a3d6 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -16,8 +16,8 @@
   glibcLocales,
   ensureNewerSourcesForZipFilesHook,
   darwin,
+  swift,
   xcbuild,
-  swiftPackages,
   openssl,
   getconf,
   python3,
@@ -47,7 +47,6 @@ let
     targetPlatform
     ;
   inherit (stdenv.hostPlatform) isLinux isDarwin;
-  inherit (swiftPackages) swift;
 
   releaseManifest = lib.importJSON releaseManifestFile;
   inherit (releaseManifest) sourceRepository tag;
