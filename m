From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: fix build with linux 6.1
Date: Wed, 25 Nov 2026 21:24:29 +0000
Message-ID: <593292.patch.834b5752523a@nixpkgs.nixlore.dev>
In-Reply-To: <593292@nixpkgs.nixlore.dev>
References: <593292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593292/commits/834b5752523a1b6a6d6368e3c7208410e844d0a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 1a5c11a90e0fe335825e1275b2c141cf64c9d165)
---
 pkgs/os-specific/linux/ena/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 51b06b1a1336..526ba5efefe7 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -32,7 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
   postPatch = ''
-    substituteInPlace kernel/linux/ena/configure.sh --replace-fail '^HOSTCC' '^CC'
+    # Detect the target CC instead of HOSTCC (for cross), but not the CC_FLAGS_* variables
+    substituteInPlace kernel/linux/ena/configure.sh --replace-fail '^HOSTCC' '^CC ='
   '';
 
   configurePhase = ''
