From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Thu, 02 Oct 2025 20:39:50 +0000
Message-ID: <448069.rc2400010132@nixpkgs.nixlore.dev>
In-Reply-To: <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev> <448069.patch.fa533ecbdf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#discussion_r2400010132
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
> @@ -7,6 +7,89 @@
> [...]
> +
> +                        else
> +                        # normal makefile
> +                        KDIR ?= /lib/modules/`uname -r`/build
> +
> +                        .PHONY: modules
> +                        modules:
> +                        	$(MAKE) -C $(KDIR) M=$$PWD modules

treefmt is not happy about the tabs in here, but they are required as Make is only happy with tabs.
