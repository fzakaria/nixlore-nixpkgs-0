From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Fri, 05 Dec 2025 09:32:54 +0000
Message-ID: <456989.rc2592006011@nixpkgs.nixlore.dev>
In-Reply-To: <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.patch.53943b006f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2592006011
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -12,46 +12,85 @@ let
> [...]
> +      )
> +      ++ lib.imap0 (
> +        i: a: "password \"{{password-${toString i}}}@${lib.concatStringsSep "," a.permissions}\""
> +      ) cfg.credentials
> +    );
> +    derivationArgs = {
> +      expectScript = ''
> +        spawn ${lib.getBin pkgs.buildPackages.mpd}/bin/mpd --no-daemon "$env(out)"

```suggestion
        spawn ${lib.getExe pkgs.buildPackages.mpd} --no-daemon "$env(out)"
```
