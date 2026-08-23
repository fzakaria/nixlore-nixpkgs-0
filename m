From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Sun, 23 Aug 2026 12:37:07 +0000
Message-ID: <554929.c5386033018@nixpkgs.nixlore.dev>
In-Reply-To: <554929@nixpkgs.nixlore.dev>
References: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929#issuecomment-5386033018
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poe84it Here is a different version of the patch that just patches `src` if it in the nix store:

```diff
diff --git a/kernel/Makefile b/kernel/Makefile
index 0d0dcc4..ee17ee4 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -182,6 +182,10 @@ ccflags-y += -UDEBUG -U_DEBUG -DNDEBUG
 #
 
 src ?= .
+ifneq (,$(findstring /nix/store,$(src)))
+ src := $(shell pwd)
+endif
+
 include $(src)/nvidia-modules-common.mk
 
 #
@@ -213,3 +217,7 @@ else
 endif
 
 module: $(NV_MODULE_TARGET_DEPS)
+
+modules_install: module
+	mkdir -p $(MODLIB)/misc; \
+	cp $(MODULE_OBJECT) $(MODLIB)/misc/
diff --git a/kernel/nvidia-modules-common.mk b/kernel/nvidia-modules-common.mk
index c38cb61..ac5c43b 100644
--- a/kernel/nvidia-modules-common.mk
+++ b/kernel/nvidia-modules-common.mk
@@ -21,7 +21,7 @@ module module-sign module-install package-install clean print-module-filename \
 conftest-compile-test
 
 all: install
-install: package-install
+install: module
 
 #
 # The precompiled kernel module build process requires a separation of the
```
