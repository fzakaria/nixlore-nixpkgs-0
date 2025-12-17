From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: fix for Linux 6.1.y
Date: Wed, 17 Dec 2025 17:53:15 +0000
Message-ID: <471732.patch.6062ffccd5ca@nixpkgs.nixlore.dev>
In-Reply-To: <471732@nixpkgs.nixlore.dev>
References: <471732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471732/commits/6062ffccd5ca2fb07472841ad27335df503bc9e3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1.y is old enough that we use simpledrm, but not old enough that
GOOGLE_FRAMEBUFFER_COREBOOT supports simpledrm.  Explicitly setting
GOOGLE_FRAMEBUFFER_COREBOOT to module therefore broke 6.1.y build.

Our kernel configuration system will always answer "m" where possible,
so it's not usually necessary to set options to "module" like this.
It's less fragile to rely on that default where possible.

I've checked that building the kernel configfile now works on 5.10.y,
6.1.y, 6.12.y, and 6.18.y, and checked that all these options still
get set to "m" on at least the latter two.

Fixes: fca84bde0f7d ("linux/common-config: Enable coreboot firmware drivers")
---
 pkgs/os-specific/linux/kernel/common-config.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c4f1181c64cd..5f285fa3eb5f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1411,12 +1411,6 @@ let
         # Enable coreboot firmware drivers.
         # While these are called CONFIG_GOOGLE_*, they apply to coreboot systems in general.
         GOOGLE_FIRMWARE = yes;
-        GOOGLE_CBMEM = whenAtLeast "6.2" module;
-        GOOGLE_COREBOOT_TABLE = module;
-        GOOGLE_MEMCONSOLE = module;
-        GOOGLE_MEMCONSOLE_COREBOOT = module;
-        GOOGLE_FRAMEBUFFER_COREBOOT = module;
-        GOOGLE_VPD = module;
       }
       //
         lib.optionalAttrs
