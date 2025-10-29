From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: Fix registration token generation
Date: Wed, 29 Oct 2025 08:01:20 +0000
Message-ID: <451500.rc2472054574@nixpkgs.nixlore.dev>
In-Reply-To: <451500.rc2433488630@nixpkgs.nixlore.dev>
References: <451500@nixpkgs.nixlore.dev> <451500.rc2433488630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451500#discussion_r2472054574
X-GitHub-Login: Mistyttm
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

Alright, I have a fix incoming that should fix this, and implements the default string as a nix var
