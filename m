From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucon64: init at 2.2.2
Date: Fri, 01 Aug 2025 12:34:28 +0000
Message-ID: <430088.rc2247867710@nixpkgs.nixlore.dev>
In-Reply-To: <430088.rc2247829047@nixpkgs.nixlore.dev>
References: <430088@nixpkgs.nixlore.dev> <430088.rc2247829047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430088#discussion_r2247867710
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucon64/package.nix b/pkgs/by-name/uc/ucon64/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    cd src
> +  '';
> +
> +  configureFlags = lib.optionals (!stdenv.hostPlatform.isx86) [
> +    "--disable-parallel"

Hi,

Is for fix linux aarch64 
```
 ucon64> misc/parallel.c:57:2: error: #error No sys/io.h; configure with --disable-parallel
ucon64>    57 | #error No sys/io.h; configure with --disable-parallel
ucon64>       |  ^~~~~
ucon64> misc/parallel.c: In function 'inportb':
ucon64> misc/parallel.c:294:25: warning: unused parameter 'port' [-Wunused-parameter]
ucon64>   294 | inportb (unsigned short port)
ucon64>       |          ~~~~~~~~~~~~~~~^~~~
ucon64> misc/parallel.c: In function 'inportw':
ucon64> misc/parallel.c:385:25: warning: unused parameter 'port' [-Wunused-parameter]
ucon64>   385 | inportw (unsigned short port)
ucon64>       |          ~~~~~~~~~~~~~~~^~~~
ucon64> misc/parallel.c: In function 'outportb':
ucon64> misc/parallel.c:449:26: warning: unused parameter 'port' [-Wunused-parameter]
ucon64>   449 | outportb (unsigned short port, unsigned char byte)
ucon64>       |           ~~~~~~~~~~~~~~~^~~~
ucon64> misc/parallel.c:449:46: warning: unused parameter 'byte' [-Wunused-parameter]
ucon64>   449 | outportb (unsigned short port, unsigned char byte)
ucon64>       |                                ~~~~~~~~~~~~~~^~~~
ucon64> misc/parallel.c: In function 'outportw':
ucon64> misc/parallel.c:521:26: warning: unused parameter 'port' [-Wunused-parameter]
ucon64>   521 | outportw (unsigned short port, unsigned short word)
ucon64>       |           ~~~~~~~~~~~~~~~^~~~
ucon64> misc/parallel.c:521:47: warning: unused parameter 'word' [-Wunused-parameter]
ucon64>   521 | outportw (unsigned short port, unsigned short word)
ucon64>       |                                ~~~~~~~~~~~~~~~^~~~
ucon64> misc/parallel.c: In function 'inportb':
ucon64> misc/parallel.c:381:1: warning: control reaches end of non-void function [-Wreturn-type]
ucon64>   381 | }
ucon64>       | ^
ucon64> misc/parallel.c: In function 'inportw':
ucon64> misc/parallel.c:445:1: warning: control reaches end of non-void function [-Wreturn-type]
ucon64>   445 | }
ucon64>       | ^
ucon64> make: *** [Makefile:174: misc/parallel.o] Error 1
```

Best Regards
