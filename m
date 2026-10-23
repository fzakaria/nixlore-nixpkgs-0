From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limboole: init at 1.2
Date: Fri, 23 Oct 2026 13:43:23 +0000
Message-ID: <576007.rc4360179092@nixpkgs.nixlore.dev>
In-Reply-To: <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
References: <576007@nixpkgs.nixlore.dev> <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576007#discussion_r4360179092
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limboole/package.nix b/pkgs/by-name/li/limboole/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  preBuild = ''
> +    export CFLAGS="-O3 -DNDEBUG -DVERSION=${finalAttrs.version} -DLIMBOOLE_USE_LINGELING -I${lingeling}/include -DLIMBOOLE_USE_PICOSAT -I${picosat}/include/picosat -Wall"
> +    export LIBS="-llgl -lpicosat"
> +  '';
> +

```suggestion
  env = {
    NIX_CFLAGS_COMPILE = "-O3 -DNDEBUG -DVERSION=${finalAttrs.version} -DLIMBOOLE_USE_LINGELING -I${lingeling}/include -DLIMBOOLE_USE_PICOSAT -I${picosat}/include/picosat -Wall";
    NIX_LDFLAGS = "-llgl -lm -lpicosat";
  };
```
This is my fault because I thought the use of these variables was discouraged, but I don't think that's actually the case.  This seems like the cleanest way to do it.  The short of it is that these variables are used when the compiler/linker are invoked, so we don't need to deal with any of the stuff in the Makefile here.  It also looks like the gha build failed because it couldn't find `sqrt` from `math.h`.
