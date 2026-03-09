From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use evalModule to typecheck plugins config
Date: Mon, 09 Mar 2026 16:08:39 +0000
Message-ID: <488793.rc2906435783@nixpkgs.nixlore.dev>
In-Reply-To: <488793.rc2890892168@nixpkgs.nixlore.dev>
References: <488793@nixpkgs.nixlore.dev> <488793.rc2890892168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488793#discussion_r2906435783
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  pluginWithConfigType =
> +    with lib;
> +    types.submodule {
> +      options = {
> +        config = mkOption {
> +          type = types.nullOr types.lines;
> +          description = "Script to configure this plugin. The scripting language should match type.";

Exactly. I am not sure the "type" approach of HM is the correct one, we would need to discuss the best approach in another issue. I am going to fix this to hint as viml for now.
