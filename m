From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Fri, 21 Aug 2026 20:57:11 +0000
Message-ID: <554929.c5375327843@nixpkgs.nixlore.dev>
In-Reply-To: <554929@nixpkgs.nixlore.dev>
References: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929#issuecomment-5375327843
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following attribute fixes the build, but I can't use it as-is because the nix formatter really dislikes the inline makefile.
```nix
      # compatibility with kernel-modules.nix
      postPatch = ''
        sed -i \
          -e 's/src ?= ./src = \$(shell pwd)/' \
          -e 's/install: package-install/install: module/' \
          kernel/nvidia-modules-common.mk
        cat << EOF >> kernel/Makefile

        modules_install: module
        	mkdir -p \$(MODLIB)/misc; \
        	cp \$(MODULE_OBJECT) \$(MODLIB)/misc/
        EOF
      '';
```
The root issue is that the new `kernel-modules.nix` uses the standard KBuild features, but this version of the nvidia driver predates these features and does weird things.
