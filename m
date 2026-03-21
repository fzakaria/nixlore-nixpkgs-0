From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: remove isXen
Date: Sat, 21 Mar 2026 04:49:26 +0000
Message-ID: <501848.patch.abdbeb7205c9@nixpkgs.nixlore.dev>
In-Reply-To: <501848@nixpkgs.nixlore.dev>
References: <501848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501848/commits/abdbeb7205c949417349d58b3640d6c5f61d69fa
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from https://github.com/NixOS/nixpkgs/commit/25208eeaba9e009a8248d1f720d1d5cc130dd05a
---
 pkgs/os-specific/linux/kernel/build.nix   | 1 -
 pkgs/os-specific/linux/kernel/generic.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index c24bb2dd0717..e7068efa3afe 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -530,7 +530,6 @@ lib.makeOverridable (
         isHardened
         withRust
         ;
-      isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
       baseVersion = lib.head (lib.splitString "-rc" version);
       kernelOlder = lib.versionOlder baseVersion;
       kernelAtLeast = lib.versionAtLeast baseVersion;
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 9d4c4f19f1c5..32f8fd8f5e9b 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -317,7 +317,6 @@ lib.makeOverridable (
             isZen
             isHardened
             ;
-          isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
 
           # Adds dependencies needed to edit the config:
           # nix-shell '<nixpkgs>' -A linux.configEnv --command 'make nconfig'
