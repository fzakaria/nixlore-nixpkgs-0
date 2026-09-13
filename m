From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/common-config: enable AMD_PMF_UTIL_SUPPORT on >= 7.3
Date: Sun, 13 Sep 2026 22:37:52 +0000
Message-ID: <563024.patch.9d6cab4c69df@nixpkgs.nixlore.dev>
In-Reply-To: <563024@nixpkgs.nixlore.dev>
References: <563024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563024/commits/9d6cab4c69df33874683bad7aa1d6e1a3c295e2d
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMD_PMF_UTIL_SUPPORT was deferred from the initial 7.3-rc1 commit due to a link-time build failure, now fixed upstream in 7.3-rc3.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a8197f1c8265..bf7ba4373479 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -185,6 +185,7 @@ let
       X86_INTEL_LPSS = yes;
       X86_INTEL_PSTATE = yes;
       X86_AMD_PSTATE = whenAtLeast "5.17" yes;
+      AMD_PMF_UTIL_SUPPORT = whenAtLeast "7.3" yes;
       # Intel DPTF (Dynamic Platform and Thermal Framework) Support
       ACPI_DPTF = yes;
 
