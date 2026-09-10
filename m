From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 10 Sep 2026 18:12:42 +0000
Message-ID: <539076.rc3982133226@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3629513470@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3629513470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3982133226
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -309,21 +312,24 @@ let
> [...]
>        runOpts = lib.escapeShellArgs (
> -        commonOpts
> -        ++ [ "run" ]
> +        [ "run" ]
> +        ++ commonOpts
> +        ++ [
> +          "--no-random-sleep"
> +          "--renew-force"

`runOpts` is not limited to initial issuance. NixOS also uses it when the stored certificate key, certificate, or account key is missing. If lego's certificate resource still exists, `lego run` selects its renewal path.

In that path, when the profile and domains are unchanged, `getARIInfo()` runs before the renewal-period guard that checks `--renew-force`. `--renew-force` only bypasses that later guard. It does not suppress the ARI `replaces` identifier. `--ari-disable` does. A stale identifier can cause the CA to reject the order, as in [#448921](https://redirect.github.com/NixOS/nixpkgs/issues/448921).

With no certificate resource, lego takes the obtain path and neither flag has an effect. The normal `renewOpts` path remains ARI-enabled by default.
