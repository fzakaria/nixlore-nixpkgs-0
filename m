From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/59] linuxPackages.deepin-anything-module: drop
Date: Sat, 02 Aug 2025 07:02:50 +0000
Message-ID: <430298.patch.96e751adaf2f@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/96e751adaf2f25ec90275a1b59942dc2bdc0e316
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rest of Deepin will also be dropped.
---
 .../linux/deepin-anything-module/default.nix  | 29 -------------------
 pkgs/top-level/linux-kernels.nix              |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/deepin-anything-module/default.nix

diff --git a/pkgs/os-specific/linux/deepin-anything-module/default.nix b/pkgs/os-specific/linux/deepin-anything-module/default.nix
deleted file mode 100644
index 416260f3a6e6..000000000000
--- a/pkgs/os-specific/linux/deepin-anything-module/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  stdenv,
-  deepin,
-  kernel,
-}:
-
-stdenv.mkDerivation {
-  pname = "deepin-anything-module";
-  inherit (deepin.deepin-anything) version src;
-  sourceRoot = "${deepin.deepin-anything.src.name}/src/kernelmod";
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  buildPhase = ''
-    runHook preBuild
-    make kdir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D -t $out/lib/modules/${kernel.modDirVersion}/extra *.ko
-    runHook postInstall
-  '';
-
-  meta = deepin.deepin-anything.meta // {
-    description = "Deepin Anything file search tool (kernel modules)";
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 05e6ff2ef64d..8e87e80b1a65 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -395,8 +395,6 @@ in
 
         cpupower = callPackage ../os-specific/linux/cpupower { };
 
-        deepin-anything-module = callPackage ../os-specific/linux/deepin-anything-module { };
-
         ddcci-driver = callPackage ../os-specific/linux/ddcci { };
 
         dddvb = callPackage ../os-specific/linux/dddvb { };
