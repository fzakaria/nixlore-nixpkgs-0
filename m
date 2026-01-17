From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 16:29:06 +0000
Message-ID: <446307.rc2701263294@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701263294
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,18 +88,99 @@ in
> [...]
> +      default = { };
> +    };
> +
> +    settings = lib.mkOption {
> +      description = "Config options for the main config file.";
> +      type = lib.types.submodule {
> +        options = {
> +          general = lib.mkOption {

Wouldn't it be better to name it `config` instead of `general`? This is the content of the `config.yaml` file after all.
