From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cross: build riscv64 dotnet bootstrap
Date: Wed, 14 Oct 2026 15:42:56 +0000
Message-ID: <574041.patch.3820f61b9d32@nixpkgs.nixlore.dev>
In-Reply-To: <574041@nixpkgs.nixlore.dev>
References: <574041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574041/commits/3820f61b9d32aa807e122a640baf3dd21c65511d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 83545228065e..8fb3dbd4dad2 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -247,7 +247,12 @@ in
   aarch64-musl = mapTestOnCross systems.examples.aarch64-multiplatform-musl linuxCommon;
 
   # Linux on RISCV
-  riscv64 = mapTestOnCross systems.examples.riscv64 linuxCommon;
+  riscv64 = mapTestOnCross systems.examples.riscv64 (
+    linuxCommon
+    // {
+      dotnetCorePackages.dotnet_10.sdk = [ "x86_64-linux" ];
+    }
+  );
   riscv32 = mapTestOnCross systems.examples.riscv32 linuxCommon;
 
   # Linux on LoongArch
@@ -344,6 +349,22 @@ in
     in
     linux // freebsd // cygwin;
 
+  # Seed for native riscv64 .NET: an x86_64-built cross stage0 (pkgsReverseCross)
+  dotnetRiscv64Bootstrap =
+    let
+      pkgs = import ../.. (nixpkgsArgs // { localSystem = "riscv64-linux"; });
+      mkJob =
+        drv:
+        assert elem drv.system supportedSystems;
+        hydraJob' drv;
+    in
+    {
+      dotnet_8 = mkJob pkgs.dotnetCorePackages.dotnet_8.vmr.stage0.sdk;
+      dotnet_9 = mkJob pkgs.dotnetCorePackages.dotnet_9.vmr.stage0.sdk;
+      dotnet_10 = mkJob pkgs.dotnetCorePackages.dotnet_10.vmr.stage0.sdk;
+      dotnet_11 = mkJob pkgs.dotnetCorePackages.dotnet_11.vmr.stage0.sdk;
+    };
+
   # Cross-built nixStatic for platforms for enabled-but-unsupported platforms
   mips64el-nixCrossStatic = mapTestOnCross systems.examples.mips64el-linux-gnuabi64 nixCrossStatic;
   powerpc64le-nixCrossStatic = mapTestOnCross systems.examples.powernv nixCrossStatic;
