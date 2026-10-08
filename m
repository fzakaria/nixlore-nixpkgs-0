From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx-{bin,metal}: disable bot updates for Darwin wheels
Date: Thu, 08 Oct 2026 23:12:08 +0000
Message-ID: <571914.patch.bdb86c177f88@nixpkgs.nixlore.dev>
In-Reply-To: <571914@nixpkgs.nixlore.dev>
References: <571914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571914/commits/bdb86c177f888589b86951b9cd72d3af0b4025a8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails as follows:
https://nixpkgs-update-logs.nixos.org/python3Packages.mlx-bin/2026-10-06.log

error: mlx-bin: unsupported Python version or system: 3.14-x86_64-linux

Even if we were to fix the update script to work under linux, the bot
won't post an update anyway because it only posts for changes that
produce at least one linux derivation change.
---
 pkgs/development/python-modules/mlx/bin.nix   | 2 ++
 pkgs/development/python-modules/mlx/metal.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index de087cb705ee..7e81a43f98de 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -61,6 +61,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mlx" ];
 
+  # The bot requires a Linux build, but these wheels only support Darwin.
+  # nixpkgs-update: no auto update
   passthru.updateScript = callPackage ./update-wheels.nix { };
 
   passthru.srcs = {
diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
index 8c53acb0fc6b..7fbd1ef994eb 100644
--- a/pkgs/development/python-modules/mlx/metal.nix
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
 
   passthru = {
     inherit macosVariant srcs;
+    # The bot requires a Linux build, but these wheels only support Darwin.
+    # nixpkgs-update: no auto update
     updateScript = callPackage ./update-wheels.nix { };
   };
 
