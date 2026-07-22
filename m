From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Wed, 22 Jul 2026 10:35:40 +0000
Message-ID: <539076.rc3629513470@nixpkgs.nixlore.dev>
In-Reply-To: <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3629513470
X-GitHub-Login: debtquity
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

If `runOpts` are only invoked on initial certificate creation, why is `--ari-disable` necessary here? Especially in the presence of `--renew-force`.
