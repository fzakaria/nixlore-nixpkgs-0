From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use evalModule to typecheck plugins config
Date: Thu, 05 Mar 2026 15:55:23 +0000
Message-ID: <488793.rc2890897404@nixpkgs.nixlore.dev>
In-Reply-To: <488793.patch.2823c34e2aea@nixpkgs.nixlore.dev>
References: <488793@nixpkgs.nixlore.dev> <488793.patch.2823c34e2aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488793#discussion_r2890897404
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
> @@ -0,0 +1,115 @@
> [...]
> +        config = mkOption {
> +          type = types.nullOr types.lines;
> +          description = "Script to configure this plugin. The scripting language should match type.";
> +          default = null;
> +        };
> +
> +        optional = mkEnableOption "optional" // {
> +          description = "Don't load by default (load with :packadd)";

```suggestion
          description = "Don't load automatically on startup (load with :packadd)";
```
