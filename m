From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Tue, 01 Dec 2026 20:31:27 +0000
Message-ID: <587339.rc4760555958@nixpkgs.nixlore.dev>
In-Reply-To: <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4760555958
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -67,26 +71,88 @@ in
> [...]
> +          If you set the `listenStream` option to anything other than the default, this will
> +          not have any effect.
> +        '';
> +      };
> +      listenStream = mkOption {
> +        type = types.str;
> +        default = "${cfg.ip}:${toString cfg.port}";
> +        defaultText = "\${ip}:\${port}";

To be equivalent to what a user might write, I think this should be


```suggestion
        defaultText = "\${config.services.webhook.ip}:\${config.services.webhook.port}";
```
