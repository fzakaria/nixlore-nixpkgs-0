From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifrost: init at 2.3.2; nixos/bifrost: init
Date: Fri, 14 Aug 2026 21:28:17 +0000
Message-ID: <521236.rc3787274270@nixpkgs.nixlore.dev>
In-Reply-To: <521236.rc3753583939@nixpkgs.nixlore.dev>
References: <521236@nixpkgs.nixlore.dev> <521236.rc3753583939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236#discussion_r3787274270
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bifrost.nix b/nixos/modules/services/misc/bifrost.nix
> @@ -0,0 +1,207 @@
> [...]
> +      '';
> +    };
> +
> +    environment = lib.mkOption {
> +      type = types.attrsOf types.str;
> +      default = { };
> +      example = {
> +        OPENAI_API_KEY = "...";

You're right, thanks.
The example now uses BIFROST_ENV_LABEL = "prod";, a non-sensitive variable, and the description points at environmentFile for provider keys.

I also extended the settings description in the same spirit, since it has the same problem: provider keys there should use the env.VARIABLE indirection, and the postgres backends of config_store / logs_store accept a password_command instead of an inline password.
