From: "Zorgosto" <34967740+Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-drivers: fix patch to keep working
Date: Fri, 23 Oct 2026 16:53:59 +0000
Message-ID: <577948.patch.c09e5039ab21@nixpkgs.nixlore.dev>
In-Reply-To: <577948@nixpkgs.nixlore.dev>
References: <577948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577948/commits/c09e5039ab21d8895c9ad772a5f7fef065351d3b
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/tuxedo-drivers/no-cp-usr.patch         | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch
index 124b79c98a17..d425f7ad28d7 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch
+++ b/pkgs/os-specific/linux/tuxedo-drivers/no-cp-usr.patch
@@ -1,12 +1,20 @@
 diff --git a/Makefile b/Makefile
-index 75a6bc1..6021d42 100644
+index 757393e..33df020 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -30,7 +30,6 @@ all:
+@@ -23,14 +23,13 @@
+ KDIR := /lib/modules/$(shell uname -r)/build
+ 
+ all:
+-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules
++	$(MAKE) -C $(KDIR) M=$(PWD) modules
  
  install: all
- 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
+-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
 -	cp -r usr /
++	$(MAKE) -C $(KDIR) M=$(PWD) modules_install
  
  clean:
- 	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
+-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
++	$(MAKE) -C $(KDIR) M=$(PWD) clean
+ 	rm -rf build/
