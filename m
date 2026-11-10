From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyaskalono: fix build by supplying zstd
Date: Tue, 10 Nov 2026 20:15:00 +0000
Message-ID: <586359.patch.b2e756148ce6@nixpkgs.nixlore.dev>
In-Reply-To: <586359@nixpkgs.nixlore.dev>
References: <586359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586359/commits/b2e756148ce6d281dedd22d2061f24c959e86dc8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up on https://github.com/NixOS/nixpkgs/pull/537108
---
 pkgs/development/python-modules/pyaskalono/default.nix | 8 +++++++-
 pkgs/top-level/python-packages.nix                     | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaskalono/default.nix b/pkgs/development/python-modules/pyaskalono/default.nix
index 0ab4a5078eab..3d7257042fab 100644
--- a/pkgs/development/python-modules/pyaskalono/default.nix
+++ b/pkgs/development/python-modules/pyaskalono/default.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
   pytestCheckHook,
   rustPlatform,
-  nix-update-script,
+  pkg-config,
+  zstd,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,11 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..7a51cc30f4c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14649,7 +14649,7 @@ self: super: with self; {
 
   pyarrow-hotfix = callPackage ../development/python-modules/pyarrow-hotfix { };
 
-  pyaskalono = callPackage ../development/python-modules/pyaskalono { };
+  pyaskalono = callPackage ../development/python-modules/pyaskalono { inherit (pkgs) zstd; };
 
   pyasn = callPackage ../development/python-modules/pyasn { };
 
