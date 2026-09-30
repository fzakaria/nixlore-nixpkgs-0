From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdht: init at 0.28
Date: Wed, 30 Sep 2026 12:03:18 +0000
Message-ID: <568362.rc4144351151@nixpkgs.nixlore.dev>
In-Reply-To: <568362.patch.eb90c3b8f2f2@nixpkgs.nixlore.dev>
References: <568362@nixpkgs.nixlore.dev> <568362.patch.eb90c3b8f2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568362#discussion_r4144351151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    $CC $NIX_CFLAGS_COMPILE -fPIC -Wall -c -o dht.o dht.c
> +    $CC -shared -Wl,-soname,libdht.so.0 -o libdht.so.0 dht.o
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

```suggestion
  # No install target in upstream's Makefile too.
  installPhase = ''
```
