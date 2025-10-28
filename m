From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard-networkd: fix `fwMark` type error
Date: Tue, 28 Oct 2025 22:12:57 +0000
Message-ID: <455449.rc2471200583@nixpkgs.nixlore.dev>
In-Reply-To: <455449.patch.3d956275ea1d@nixpkgs.nixlore.dev>
References: <455449@nixpkgs.nixlore.dev> <455449.patch.3d956275ea1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455449#discussion_r2471200583
X-GitHub-Login: Majiir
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

```
(builtins.fromTOML "v=${interface.fwMark}").v
```

It isn't obvious what this does and what values might be accepted by this expression. Errors could be confusing as well. I would suggest using something more explicit like `lib.trivial.fromHexString` instead.
