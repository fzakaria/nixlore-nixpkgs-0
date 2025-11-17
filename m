From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assorted UI applications: add man output
Date: Mon, 17 Nov 2025 20:01:33 +0000
Message-ID: <459885.rc2535360440@nixpkgs.nixlore.dev>
In-Reply-To: <459885.patch.cb435e16c0b1@nixpkgs.nixlore.dev>
References: <459885@nixpkgs.nixlore.dev> <459885.patch.cb435e16c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459885#discussion_r2535360440
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
> @@ -41,6 +42,9 @@ symlinkJoin {
>      for each in gimp gimp-console; do
>        ln -sf "$each-${exeVersion}" $out/bin/$each
>      done
> +
> +    mkdir $man
> +    lndir -silent "${gimp.man}" "$man"

Not a blocker, but I tried the following with `home-manager build` and `nixos-config build`, both build successfully.

```suggestion
    ln -s ${gimp.man} $man
```
