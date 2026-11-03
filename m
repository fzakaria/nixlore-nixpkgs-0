From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Tue, 03 Nov 2026 18:06:15 +0000
Message-ID: <572618.rc4458611911@nixpkgs.nixlore.dev>
In-Reply-To: <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4458611911
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -156,9 +184,117 @@ in
> [...]
> +
> +        default = { };
> +        type = types.submodule {
> +          freeformType = types.attrsOf (
> +            types.oneOf [
> +              types.str
> +            ]
> +          );

I think the `types.oneOf` is redundant, unless I am missing some internal behavior or whatever:


```suggestion
          freeformType = types.attrsOf types.str;
```
