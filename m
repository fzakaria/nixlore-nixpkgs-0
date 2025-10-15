From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: Fix registration token generation
Date: Wed, 15 Oct 2025 17:55:05 +0000
Message-ID: <451500.rc2433488630@nixpkgs.nixlore.dev>
In-Reply-To: <451500.patch.3235a62c71f3@nixpkgs.nixlore.dev>
References: <451500@nixpkgs.nixlore.dev> <451500.patch.3235a62c71f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451500#discussion_r2433488630
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -425,8 +425,11 @@ in
>            envsubst \
>              -o '${settingsFile}' \
>              -i '${settingsFileUnformatted}'
> -          config_has_tokens=$(yq '.appservice | has("as_token") and has("hs_token")' '${settingsFile}')
> +          as_token=$(yq '.appservice.as_token' '${settingsFile}')
> +          hs_token=$(yq '.appservice.hs_token' '${settingsFile}')
>            registration_already_exists=$([[ -f '${registrationFile}' ]] && echo "true" || echo "false")
> +          default_token="This value is generated when generating the registration"

I think this should be a variable. Then you can set it somewhere at the beginning and use it consistently throughout this file wherever you are using it.
