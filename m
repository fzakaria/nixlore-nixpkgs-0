From: "Zorgosto" <Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Mon, 26 Oct 2026 19:40:36 +0000
Message-ID: <577948.c6425601507@nixpkgs.nixlore.dev>
In-Reply-To: <577948@nixpkgs.nixlore.dev>
References: <577948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577948#issuecomment-6425601507
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for this!
> 
> However, the rewritten `no-cp-usr.patch` does not apply to the 4.25.0 Makefile, so the package fails to build for both `linuxPackages_latest` (7.3) and `linuxPackages` (6.18.58):
> 
> ```
> patching file Makefile
> Hunk #1 FAILED at 21.
> 1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej
> ```
> 
> The reason is that the patch no longer has its original whitespace: the blank context lines are missing their leading space, and the context line before `rm -rf build/` has a space where the Makefile has a tab. The hunk header also starts at line 21, while the change is at line 23 in 4.25.0.
> 
> This version, generated with `git diff` from the v4.25.0 Makefile with the same changes, applies without fuzz:
> 
> ```diff
> diff --git a/Makefile b/Makefile
> index 757393e..33df020 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -23,14 +23,13 @@
>  KDIR := /lib/modules/$(shell uname -r)/build
>  
>  all:
> -	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules
> +	$(MAKE) -C $(KDIR) M=$(PWD) modules
>  
>  install: all
> -	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
> -	cp -r usr /
> +	$(MAKE) -C $(KDIR) M=$(PWD) modules_install
>  
>  clean:
> -	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
> +	$(MAKE) -C $(KDIR) M=$(PWD) clean
>  	rm -rf build/
>  
>  package: package-deb package-rpm package-alpm
> ```
> 
> With this patch, the PR builds for both kernels. I also run equivalent changes as an override on an InfinityBook Pro AMD Gen10 with Linux 7.3.
> 
> Side note: ideally, #578782 gets merged before or together with this PR. Otherwise, InfinityBook Pro AMD Gen9 and Gen10 laptops that run tailord will encounter the `PROCHOT` throttling described there.

I added that make file without the last two lines as the package line is the same anyway. We can wait for the merge of #578782
