From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel/common-config: fix build on i686
Date: Thu, 03 Dec 2026 18:17:21 +0000
Message-ID: <597158.patch.2229bfc571d5@nixpkgs.nixlore.dev>
In-Reply-To: <597158@nixpkgs.nixlore.dev>
References: <597158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597158/commits/2229bfc571d58f113efbbfcecd66218894f794ba
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 28234dc605b5..5cfdc9cfeef0 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -182,7 +182,7 @@ let
       X86_INTEL_LPSS = yes;
       X86_INTEL_PSTATE = yes;
       X86_AMD_PSTATE = yes;
-      AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" yes;
+      AMD_PMF_UTIL_SUPPORT = lib.mkIf stdenv.hostPlatform.is64bit (whenAtLeast "7.3" yes);
       # Intel DPTF (Dynamic Platform and Thermal Framework) Support
       ACPI_DPTF = yes;
 
@@ -301,7 +301,7 @@ let
       XDP_SOCKETS = yes;
       XDP_SOCKETS_DIAG = yes;
       WAN = yes;
-      TCP_AO = whenAtLeast "6.7" yes;
+      TCP_AO = lib.mkIf stdenv.hostPlatform.is64bit (whenAtLeast "6.7" yes);
       TCP_CONG_ADVANCED = yes;
       TCP_CONG_CUBIC = yes; # This is the default congestion control algorithm since 2.6.19
       # Required by systemd per-cgroup firewalling
