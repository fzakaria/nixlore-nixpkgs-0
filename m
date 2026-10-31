From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable strictDeps
Date: Sat, 31 Oct 2026 09:05:43 +0000
Message-ID: <581314.patch.4f64ec742590@nixpkgs.nixlore.dev>
In-Reply-To: <581314@nixpkgs.nixlore.dev>
References: <581314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581314/commits/4f64ec742590f755a532f3e14b8e5f678d443521
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix   | 1 +
 pkgs/os-specific/linux/kernel/generic.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 7c6992e53ccc..03b32b17ba74 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -193,6 +193,7 @@ lib.makeOverridable (
     inherit pname version src;
 
     __structuredAttrs = true;
+    strictDeps = true;
 
     enableParallelBuilding = true;
 
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5790a2daeec7..cb5befcab839 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -244,6 +244,7 @@ lib.makeOverridable (
       enableParallelBuilding = true;
 
       __structuredAttrs = true;
+      strictDeps = true;
 
       passthru = rec {
         module = import ../../../../nixos/modules/system/boot/kernel_config.nix;
