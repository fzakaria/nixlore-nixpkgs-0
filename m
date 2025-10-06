From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Mon, 06 Oct 2025 15:06:30 +0000
Message-ID: <445176.rc2406882004@nixpkgs.nixlore.dev>
In-Reply-To: <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2406882004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -19,47 +26,67 @@ in
> [...]
> +              description = ''
> +                Provide the path where n8n will create the .n8n folder.
> +                This directory stores user-specific data, such as database file and encryption key.
> +              '';
> +            };
> +            N8N_DIAGNOSTICS_ENABLED = lib.mkOption {
> +              type = lib.types.str;
> +              default = "false";

```suggestion
              type = with lib.types; coercedTo bool toString str;
              default = false;
```
