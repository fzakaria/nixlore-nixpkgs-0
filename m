From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hwloc: enable strictDeps
Date: Tue, 24 Nov 2026 13:14:42 +0000
Message-ID: <592563.patch.2673a10f1680@nixpkgs.nixlore.dev>
In-Reply-To: <592563@nixpkgs.nixlore.dev>
References: <592563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592563/commits/2673a10f168022eba325e0cc78f82ba360ff768c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwloc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hw/hwloc/package.nix b/pkgs/by-name/hw/hwloc/package.nix
index f84073e567cf..79fcc6154d4a 100644
--- a/pkgs/by-name/hw/hwloc/package.nix
+++ b/pkgs/by-name/hw/hwloc/package.nix
@@ -11,6 +11,7 @@
   x11Support ? false,
   libx11,
   cairo,
+  bashNonInteractive,
   config,
   enableCuda ? config.cudaSupport,
   cudaPackages,
@@ -47,12 +48,17 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libx11
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+    bashNonInteractive
+  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ numactl ]
   ++ lib.optionals enableCuda [ cudaPackages.cuda_cudart ];
 
   # Since `libpci' appears in `hwloc.pc', it must be propagated.
   propagatedBuildInputs = lib.optional stdenv.hostPlatform.isLinux pciutils;
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
