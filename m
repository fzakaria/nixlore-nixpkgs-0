From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch-ebpf: fails to build against kernel 6.19.2
Date: Mon, 23 Feb 2026 19:13:57 +0000
Message-ID: <492766.c3946781022@nixpkgs.nixlore.dev>
In-Reply-To: <492766@nixpkgs.nixlore.dev>
References: <492766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492766#issuecomment-3946781022
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to get my system to build, I was able to apply the patch from [this upstream bug report](https://github.com/evilsocket/opensnitch/issues/1537). Limited testing shows that everything is operational.

```nix
      boot.kernelPackages = lib.mkForce (
        pkgs.linuxPackages_latest.extend (
          lfinal: lprev: {
            opensnitch-ebpf = lprev.opensnitch-ebpf.overrideAttrs (old: {
              patches = (old.patches or [ ]) ++ [ ./fix-ebpf-6-19.patch ];
              patchFlags = [ "-p2" ];
              makeFlags = (old.makeFlags or [ ]) ++ [
                "KERNEL_VER=${lprev.kernel.version}"
              ];
            });
          }
        )
    )

```

The patch in question:

```diff
diff --git a/ebpf_prog/Makefile b/ebpf_prog/Makefile
index 558508f..1e6e4ba 100644
--- a/ebpf_prog/Makefile
+++ b/ebpf_prog/Makefile
@@ -6,6 +6,10 @@
 KERNEL_VER ?= $(shell ls -d /lib/modules/*/source | sort | tail -1 | cut -d/ -f4)
 KERNEL_DIR ?= /lib/modules/$(KERNEL_VER)/source
 KERNEL_HEADERS ?= /usr/src/linux-headers-$(KERNEL_VER)/
+KERNEL_6_19_CHECK = $(shell expr "$(KERNEL_VER)" \>= "6.19")
+ifeq ($(KERNEL_6_19_CHECK),1)
+       KERNEL_6_19_FLAGS = -Wno-microsoft-anon-tag -fms-extensions
+endif
 CC = clang
 LLC ?= llc
 ARCH ?= $(shell uname -m)
@@ -59,6 +63,7 @@ CFLAGS = -I. \
 	-Wno-tautological-compare \
 	-Wno-unknown-warning-option  \
 	-fno-stack-protector \
+	$(KERNEL_6_19_FLAGS) \
 	-g -O2 -emit-llvm
 
 all: $(BIN)

```
