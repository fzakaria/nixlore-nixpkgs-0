From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Mon, 08 Dec 2025 21:21:19 +0000
Message-ID: <460845.rc2600180968@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590608257@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2600180968
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mkdir -p "$out/bin" "$out/share/microhs-hugs"
> +    cp -r . "$out/share/microhs-hugs/src"
> +
> +    {
> +      printf ${lib.escapeShellArg ''
> +        #!${runtimeShell}
> +        s='%s/share/microhs-hugs/src'
> +        exec ${hugs}/bin/runhugs "+P$s/hugs:$s/src:$s/paths:{Hugs}/packages/*:hugs/obj" -98 +o +w -h100m "$s/hugs/Main.hs" "$@"

Hugs is not a compiler.

The bootstrap chain here is:

1. Build Hugs (already packaged)
2. Create `mhs` stage 0, i.e. boot: `mhs` interpreted via `runhugs`
3. Create `mhs` stage 1: `mhs` built with `mhs` stage 0 via direct command
4. Create `mcabal` stage 1: `mcabal` built with `mhs` stage 1 via `make`
5. Create `mhs` stage 2: `mhs` built with `mhs` stage 1 via `mcabal` stage 1
6. Create `mcabal` stage 2: `mcabal` built with `mhs` stage 2 via `mcabal` stage 2

(I wanted to use `mcabal` stage 2 in `mkDerivation` but I think I ended up not doing that because even with overrides I couldn't get it to stop giving infinite recursion errors.)
