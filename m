From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidiaPackages.legacy_535: drop
Date: Tue, 10 Feb 2026 11:31:22 +0000
Message-ID: <489047.patch.62ee4aa343af@nixpkgs.nixlore.dev>
In-Reply-To: <489047@nixpkgs.nixlore.dev>
References: <489047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489047/commits/62ee4aa343af5d3b68b5f5b1b10269d2a62f5104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing from #451618, it is a good time to remove it - enough time
before the next release.
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 11 -----------
 pkgs/top-level/linux-kernels.nix              |  3 ++-
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 34d157be5f6c..8999a928faa4 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -154,17 +154,6 @@ rec {
   # If you add a legacy driver here, also update `top-level/linux-kernels.nix`,
   # adding to the `nvidia_x11_legacy*` entries.
 
-  # Last one without the bug reported here:
-  # https://bbs.archlinux.org/viewtopic.php?pid=2155426#p2155426
-  legacy_535 = generic {
-    version = "535.274.02";
-    sha256_64bit = "sha256-O071TwaZHm3/94aN3nl/rZpFH+5o1SZ9+Hyivo5/KTs=";
-    sha256_aarch64 = "sha256-PgHcrqGf4E+ttnpho+N8SKsMQxnZn29fffHXGbeAxRw=";
-    openSha256 = "sha256-4KRHuTxlU0GT/cWf/j3aR7VqWpOez1ssS8zj/pYytes=";
-    settingsSha256 = "sha256-BXQMXKybl9mmsp+Y+ht1RjZqnn/H3hZfyGcKIGurxrI=";
-    persistencedSha256 = "sha256-/ZvAsvTjjiM/U3gn0DbxUguC3VvHbopyQ3u6+RYkzKk=";
-  };
-
   # Last one supporting Kepler architecture
   legacy_470 =
     let
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index ee208018b454..618947f884b1 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -312,6 +312,8 @@ in
         linux_rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11";
 
         linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
+
+        nvidia_x11_legacy535 = throw "nvidiaPackages.legacy_535 has reached end of life, see https://endoflife.date/nvidia";
       }
     )
   );
@@ -489,7 +491,6 @@ in
         nvidia_x11_legacy340 = nvidiaPackages.legacy_340;
         nvidia_x11_legacy390 = nvidiaPackages.legacy_390;
         nvidia_x11_legacy470 = nvidiaPackages.legacy_470;
-        nvidia_x11_legacy535 = nvidiaPackages.legacy_535;
         nvidia_x11_production = nvidiaPackages.production;
         nvidia_x11_vulkan_beta = nvidiaPackages.vulkan_beta;
         nvidia_dc = nvidiaPackages.dc;
