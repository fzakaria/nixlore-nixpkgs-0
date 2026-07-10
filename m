From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 16:04:31 +0000
Message-ID: <526624.rc3560310165@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.45b80cfb9922@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.45b80cfb9922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3560310165
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
> @@ -29,6 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postFixup = lib.optionalString useWrappedDaemon ''
> +    files=($out/share/systemd/user/*)
> +
> +    for file in ''${files[*]}; do
> +      substituteInPlace $file \
> +        --replace "$out/libexec/oo7-daemon" "/run/wrappers/bin/oo7-daemon"
> +    done
> +  '';

`--replace` is deprecated, and we can substitute only `oo7-daemon.service` because everything else just symlinks it

```suggestion
  postFixup = lib.optionalString useWrappedDaemon ''
    substituteInPlace "$out/share/systemd/user/oo7-daemon.service" \
      --replace-fail "$out/libexec/oo7-daemon" "/run/wrappers/bin/oo7-daemon"
  '';
```
