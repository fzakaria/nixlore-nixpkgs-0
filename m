From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard-networkd: fix `fwMark` type error
Date: Wed, 29 Oct 2025 00:29:58 +0000
Message-ID: <455449.rc2471430194@nixpkgs.nixlore.dev>
In-Reply-To: <455449.rc2471200583@nixpkgs.nixlore.dev>
References: <455449@nixpkgs.nixlore.dev> <455449.rc2471200583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455449#discussion_r2471430194
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
> @@ -52,7 +52,8 @@ let
>        wireguardConfig = removeNulls {
>          PrivateKey = "@${privateKeyCredential name}";
>          ListenPort = interface.listenPort;
> -        FirewallMark = interface.fwMark;
> +        FirewallMark =
> +          if interface.fwMark == null then null else (builtins.fromTOML "v=${interface.fwMark}").v;

`fromHexString` essentially does the same thing.

If using `fromHexString`, an additional if condition would be required to check for the `0x` prefix. Since the actual value is required to be an `int`, it would still rely on `fromTOML` or similar fun for conversion.

The actual type of `fwMark` should be checked by the option?

Maybe wrap it by fun name.
