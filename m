From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lenovo-legion: set platform to `x86_64-linux`
Date: Thu, 16 Oct 2025 06:41:04 +0000
Message-ID: <452491.patch.d3f93869f6b3@nixpkgs.nixlore.dev>
In-Reply-To: <452491@nixpkgs.nixlore.dev>
References: <452491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452491/commits/d3f93869f6b396195ddfcef3c5b3751d2161f841
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is the only supported one.
---
 pkgs/os-specific/linux/lenovo-legion/app.nix     | 2 +-
 pkgs/os-specific/linux/lenovo-legion/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 81b3468c5a10..472947f1b0dd 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -64,7 +64,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Utility to control Lenovo Legion laptop";
     homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       ulrikstrid
       logger
diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
index 006d929bd8a3..22a33305043c 100644
--- a/pkgs/os-specific/linux/lenovo-legion/default.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     description = "Linux kernel module for controlling fan and power in Lenovo Legion laptops";
     homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = [ lib.maintainers.ulrikstrid ];
     broken = kernel.kernelOlder "5.15";
   };
