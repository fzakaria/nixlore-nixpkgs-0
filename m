From: "conatsera" <conatsera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36
Date: Thu, 27 Nov 2025 11:39:22 +0000
Message-ID: <456509.c3585399532@nixpkgs.nixlore.dev>
In-Reply-To: <456509@nixpkgs.nixlore.dev>
References: <456509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456509#issuecomment-3585399532
X-GitHub-Login: conatsera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the new patch comes with the following changes if a reviewer would like to see what this changes:
```
diff -rab 33/debian/changelog 36/debian/changelog
0a1,19
> tcp-wrappers (7.6.q-36) unstable; urgency=medium
> 
>   * Added patch fix_gcc15 to fix the K&R prototypes. (Closes: #1097974)
> 
>  -- Marco d'Itri <md@linux.it>  Fri, 21 Feb 2025 23:51:22 +0100
> 
> tcp-wrappers (7.6.q-35) unstable; urgency=medium
> 
>   * Updated the Debian patch 12_makefile_config to support make --shuffle,
>     but this time for real thanks to Santiago Vila. (Closes: #1091028)
> 
>  -- Marco d'Itri <md@linux.it>  Sun, 05 Jan 2025 15:25:23 +0100
> 
> tcp-wrappers (7.6.q-34) unstable; urgency=medium
> 
>   * Updated the Debian patch 12_makefile_config to support make --shuffle.
> 
>  -- Marco d'Itri <md@linux.it>  Sat, 07 Dec 2024 07:10:38 +0100
> 
diff -rab 33/debian/control 36/debian/control
6c6
< Standards-Version: 4.6.2.0
---
> Standards-Version: 4.7.1.0
diff -rab 33/debian/patches/12_makefile_config 36/debian/patches/12_makefile_config
65c65
< @@ -713,11 +719,12 @@ all other: config-check tcpd tcpdmatch t
---
> @@ -711,14 +717,20 @@ all other: config-check tcpd tcpdmatch t
67c67,73
<  config-check:
---
>  # Invalidate all object files when the compiler options (CFLAGS) have changed.
>  
> -config-check:
> +cflags:
> +	echo $(CFLAGS) > cflags
> +
> +config-check: cflags
78d83
< +	@if [ ! -d shared ]; then mkdir shared; fi
79a85,87
> +shared:
> +	mkdir -p shared
> +
81a90
>  	$(AR) $(ARFLAGS) $(LIB) $(LIB_OBJ)
diff -rab 33/debian/patches/13_shlib_weaksym 36/debian/patches/13_shlib_weaksym
36c36
< +shared/%.o: %.c
---
> +shared/%.o: %.c shared
Only in 36/debian/patches: fix_gcc15
diff -rab 33/debian/patches/series 36/debian/patches/series
33a34
> fix_gcc15
Only in 36/debian: salsa-ci.yml
```
