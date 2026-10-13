From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/54] swiftPackages.swift-system: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Tue, 13 Oct 2026 03:50:28 +0000
Message-ID: <573476.patch.675ae87d0c78@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/675ae87d0c78075642417b74d4719b6830701d9c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-system/package.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
index b050bd716a9a..a36da4ca0a2d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
@@ -2,6 +2,7 @@
   lib,
   cmake,
   fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
   gitUpdater,
   ninja,
   stdenv,
@@ -43,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     swift'
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElf [
+    fixUnhelpfulCmakeRpathsHook
   ];
 
   postInstall = ''
