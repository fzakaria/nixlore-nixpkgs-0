From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/common-config: enable AMD_PMF_UTIL_SUPPORT on >= 7.3
Date: Sun, 13 Sep 2026 23:59:06 +0000
Message-ID: <563046.patch.08c95c8d9df9@nixpkgs.nixlore.dev>
In-Reply-To: <563046@nixpkgs.nixlore.dev>
References: <563046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563046/commits/08c95c8d9df9d81e37aa8074f2ff9b2bba025e0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMD_PMF_UTIL_SUPPORT was deferred from the initial 7.3-rc1 commit due to a link-time build failure, now fixed upstream in 7.3-rc3.

(cherry picked from commit 9d6cab4c69df33874683bad7aa1d6e1a3c295e2d)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 168ce9176aa3..3965a361637b 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -185,6 +185,7 @@ let
       X86_INTEL_LPSS = yes;
       X86_INTEL_PSTATE = yes;
       X86_AMD_PSTATE = whenAtLeast "5.17" yes;
+      AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" yes;
       # Intel DPTF (Dynamic Platform and Thermal Framework) Support
       ACPI_DPTF = yes;
 
