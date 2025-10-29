From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Wed, 29 Oct 2025 06:48:39 +0000
Message-ID: <456583.rc2471907311@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2471907311
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    let
> +      python = python3.withPackages (ps: with ps; [ pillow ]);
> +    in
> +    ''
> +      DESTDIR=$out PREFIX="" make install
> +      mkdir -p $dev
> +      mv $out/include $dev
> +      cat <<EOF > $out/share/systemd/user/wl_shimeji.service

```suggestion
  postInstall =
    let
      python = python3.withPackages (ps: with ps; [ pillow ]);
    in
    ''
      cat <<EOF > $out/share/systemd/user/wl_shimeji.service
```
1. `installPhase` already runs `make install` by default, except with more flags (if you need to customize them, use `installFlags`), this snippet belongs to `postInstall`
2. `mkDerivation` can handle .dev and .lib outputs automagically
