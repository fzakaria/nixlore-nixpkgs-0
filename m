From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.netatop: install module through modules_install
Date: Tue, 20 Oct 2026 08:26:54 +0000
Message-ID: <576283.patch.078feed6bef2@nixpkgs.nixlore.dev>
In-Reply-To: <576283@nixpkgs.nixlore.dev>
References: <576283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576283/commits/078feed6bef2bde1e42682e0ad838fbb8854a77d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gemini cli (gemini-3.5-flash)
---
 pkgs/os-specific/linux/netatop/fix-makefile-install.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/netatop/fix-makefile-install.patch b/pkgs/os-specific/linux/netatop/fix-makefile-install.patch
index ee998b977ee5..90f23daf2954 100644
--- a/pkgs/os-specific/linux/netatop/fix-makefile-install.patch
+++ b/pkgs/os-specific/linux/netatop/fix-makefile-install.patch
@@ -8,7 +8,7 @@ diff --color -ruN netatop-3.2.2.orig/Makefile netatop-3.2.2/Makefile
 -			cd /usr/src; dkms add -m netatop -v $(CURVERS)
 -			dkms build   -m netatop -v $(CURVERS)
 -			dkms install -m netatop -v $(CURVERS)
-+			install -m 0644 netatop.ko -Dt $(out)/lib/modules/$(KMODDIRVERSION)/extra
++			$(MAKE) -C $(KERNDIR) M=$(THISDIR) modules_install INSTALL_MOD_PATH=$(out) INSTALL_MOD_DIR=extra DEPMOD=true
  			#
 -			install netatopd -t /usr/sbin
 -			install -m 0644 netatop.service -t /lib/systemd/system
