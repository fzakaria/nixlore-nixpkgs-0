From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Mon, 27 Jul 2026 08:25:35 +0000
Message-ID: <495731.rc3655510164@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3655510164
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,439 @@
> [...]
> +
> +    environmentFile = mkOption {
> +      type = nullOr path;
> +      default = null;
> +      description = "Path to an environment file to load environment variables from.";
> +    };
> +
> +    config = mkOption {

I think it is typically called [`settings`](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).

```suggestion
    settings = mkOption {
```

In addition, you don't have to define each options exhausively.  You could explicitly define entries that
- is referenced elsewhere
- requires special validation
- is very important

and guide users to an upstream manual for the rest of the options.
