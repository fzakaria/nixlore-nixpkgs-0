From: "Walter McKelvie" <walt@mckelvie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] linux/common-config: enable RTC_INTF_DEV_UIE_EMUL
Date: Mon, 26 Oct 2026 22:02:29 +0000
Message-ID: <579405.patch.1baaf8690f15@nixpkgs.nixlore.dev>
In-Reply-To: <579405@nixpkgs.nixlore.dev>
References: <579405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579405/commits/1baaf8690f1598a3b9a2dd8b441b8da50d596e73
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f38e3dfd0d70..a80045a5179d 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1472,6 +1472,9 @@ let
         # Set system time from RTC on startup and resume
         RTC_HCTOSYS = option yes;
 
+        # Emulate RTC update interrupts for RTCs without alarm/update interrupts
+        RTC_INTF_DEV_UIE_EMUL = option yes;
+
         # Expose watchdog information in sysfs
         WATCHDOG_SYSFS = yes;
 
