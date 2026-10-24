From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybugdb: fix build on Darwin
Date: Sat, 24 Oct 2026 21:15:15 +0000
Message-ID: <578503.patch.398fee9c6971@nixpkgs.nixlore.dev>
In-Reply-To: <578503@nixpkgs.nixlore.dev>
References: <578503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578503/commits/398fee9c69718ba5ee14cb2150413170f5149edd
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cctools.libtool to nativeBuildInputs on Darwin to provide libtool
for bundling the static library.
---
 pkgs/by-name/la/ladybugdb/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/ladybugdb/package.nix b/pkgs/by-name/la/ladybugdb/package.nix
index eab013d33630..c0a02642e3da 100644
--- a/pkgs/by-name/la/ladybugdb/package.nix
+++ b/pkgs/by-name/la/ladybugdb/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  cctools,
   cmake,
   ninja,
   python3,
@@ -33,7 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     python3
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
 
   nativeInstallCheckInputs = [
     versionCheckHook
