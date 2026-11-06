From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] linux: enable strictDeps
Date: Fri, 06 Nov 2026 21:59:05 +0000
Message-ID: <584175.patch.66cf38e12fb1@nixpkgs.nixlore.dev>
In-Reply-To: <584175@nixpkgs.nixlore.dev>
References: <584175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584175/commits/66cf38e12fb126549bc9bf3de003fb0b94a505ae
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f64ec742590f755a532f3e14b8e5f678d443521)
---
 pkgs/os-specific/linux/kernel/build.nix   | 1 +
 pkgs/os-specific/linux/kernel/generic.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 91340c212afd..f9af2040c338 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -187,6 +187,7 @@ lib.makeOverridable (
     inherit pname version src;
 
     __structuredAttrs = true;
+    strictDeps = true;
 
     enableParallelBuilding = true;
 
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 9f9bdd85374f..77e165b03e37 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -253,6 +253,7 @@ lib.makeOverridable (
       enableParallelBuilding = true;
 
       __structuredAttrs = true;
+      strictDeps = true;
 
       passthru = rec {
         module = import ../../../../nixos/modules/system/boot/kernel_config.nix;
