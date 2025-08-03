From: "Alex Lyon" <dev@arct.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-x11.open: allow usage with PREEMPT_RT
Date: Sun, 03 Aug 2025 01:56:16 +0000
Message-ID: <430516.patch.80fd09719cf2@nixpkgs.nixlore.dev>
In-Reply-To: <430516@nixpkgs.nixlore.dev>
References: <430516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430516/commits/80fd09719cf2f8d7c0d83812b6827e9db901dc34
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/open.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
index 108466d4e8ec..88f146c526d3 100644
--- a/pkgs/os-specific/linux/nvidia-x11/open.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/open.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (
     nativeBuildInputs = kernel.moduleBuildDependencies;
 
     makeFlags = kernelModuleMakeFlags ++ [
+      "IGNORE_PREEMPT_RT_PRESENCE=1"
       "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
       "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
       "MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
