From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-launcher.parallel-n64-core: 2.27.1 -> 2.28.0, fix build with GCC 15
Date: Sun, 01 Feb 2026 04:58:36 +0000
Message-ID: <485839.patch.d9acae033572@nixpkgs.nixlore.dev>
In-Reply-To: <485839@nixpkgs.nixlore.dev>
References: <485839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485839/commits/d9acae033572e400e953969638bcfb295925bc4e
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
index f81dfd342310..ed6d17457f6d 100644
--- a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
+++ b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
@@ -15,13 +15,13 @@ in
 # Based on the libretro parallel-n64 derivation with slight tweaks
 libretro.mkLibretroCore (finalAttrs: {
   core = "parallel-n64-next";
-  version = "2.27.1";
+  version = "2.28.0";
 
   src = fetchFromGitLab {
     owner = "parallel-launcher";
     repo = "parallel-n64";
     tag = reformatVersion finalAttrs.version;
-    hash = "sha256-u4F6CbC1NEU3OWtcqMIi/teX+SS4Jq9v5M2qc9z5bXg=";
+    hash = "sha256-o5zF100TzAO7XQXau4rglr1rO+roJao43SSFhYPCPO0=";
   };
 
   extraNativeBuildInputs = [
@@ -45,6 +45,10 @@ libretro.mkLibretroCore (finalAttrs: {
     "ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
   ];
 
+  # Fix build with GCC 15
+  # Upstream issue: https://gitlab.com/parallel-launcher/parallel-n64/-/issues/18
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
     sed -i -e '1 i\CPUFLAGS += -DARM_FIX -DNO_ASM -DARM_ASM -DDONT_WANT_ARM_OPTIMIZATIONS -DARM64' Makefile \
     && sed -i -e 's,CPUFLAGS  :=,,g' Makefile
