From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 13 Dec 2025 16:39:48 +0000
Message-ID: <446307.rc2616403790@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384103535@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384103535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2616403790
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +63,99 @@ in
> [...]
> +
> +    settings = lib.mkOption {
> +      description = ''
> +        Config options for the main config file.
> +      '';
> +      type = lib.types.submodule {
> +        options = {
> +          general = lib.mkOption {

Sorry, I didn't see your comment before.

Indeed, in the way the module is written currently, if users change values in `config_paths` with a freeform submodule, things would probably break.

However, users are currently still able to access and modify those values (`services.crowdsec.settings.general.config_paths = { ... };`) so the problem can already happen.

To avoid this, there could be different solutions:
- Adding assertions to make sure those values are not modified
- Instead of using static paths (defined in local variables), we could use the paths defined in `config_paths` (setting default values)
  - This would be in my opinion a better solution than the other one
