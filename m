From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 26 Feb 2026 21:36:38 +0000
Message-ID: <489526.rc2861403626@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861348574@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861348574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2861403626
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +    "--skip=ui"
> +    "--skip=scope"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp target/*/release/gn_out/obj/librusty_v8.a $out

I built and tested on aarch64-darwin successfully. Nix on darwin has to use .a as well.
Edit: this is the result of `nix build .#deno.librusty_v8` on darwin:
```
$ file /nix/store/ilapvfv7glrhn9nh1bzx7pv5m78ynjhm-rusty_v8-145.0.0
/nix/store/ilapvfv7glrhn9nh1bzx7pv5m78ynjhm-rusty_v8-145.0.0: current ar archive
```
