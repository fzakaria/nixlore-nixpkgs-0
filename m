From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/73] haskellPackages.network: fix build on windows
Date: Wed, 15 Oct 2025 13:11:28 +0000
Message-ID: <452254.patch.9cb747d793a9@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/9cb747d793a97ccc88366186844c53afdd1d4c86
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-windows.nix    | 16 ++++++++++++++++
 pkgs/development/haskell-modules/default.nix     |  4 ++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/configuration-windows.nix

diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
new file mode 100644
index 000000000000..aeb73a95649c
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -0,0 +1,16 @@
+{ pkgs, haskellLib }:
+
+let
+  inherit (pkgs) lib;
+in
+
+with haskellLib;
+
+(self: super: {
+  # cabal2nix doesn't properly add dependencies conditional on os(windows)
+  network =
+    if pkgs.stdenv.hostPlatform.isWindows then
+      addBuildDepends [ self.temporary ] super.network
+    else
+      super.network;
+})
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index b6936742d710..08ee6219edff 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -15,6 +15,7 @@
   configurationNix ? import ./configuration-nix.nix,
   configurationArm ? import ./configuration-arm.nix,
   configurationDarwin ? import ./configuration-darwin.nix,
+  configurationWindows ? import ./configuration-windows.nix,
   configurationJS ? import ./configuration-ghcjs-9.x.nix,
 }:
 
@@ -42,6 +43,9 @@ let
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (configurationDarwin { inherit pkgs haskellLib; })
     ]
+    ++ lib.optionals stdenv.hostPlatform.isWindows [
+      (configurationWindows { inherit pkgs haskellLib; })
+    ]
     ++ lib.optionals stdenv.hostPlatform.isGhcjs [
       (configurationJS { inherit pkgs haskellLib; })
     ];
