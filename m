From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Fri, 01 May 2026 15:21:49 +0000
Message-ID: <482329.rc3173774624@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3173356268@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3173356268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3173774624
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -76,6 +76,16 @@ let
>      SystemCallArchitectures = "native";
>      UMask = "0077";
>    };
> +
> +  # Convert environment variables to be used as systemd-run arguments
> +  envArgs = lib.concatStringsSep " " (
> +    lib.mapAttrsToList (name: value: "-E \"${name}=${value}\"") pythonEnvironment
> +  );

I added this, but it makes the command not work, as it adds extra quotes to `DJANGO_LANGUAGES`: `-E "DJANGO_LANGUAGES='en-us,English;fr-fr,Français;el-el,Wrong;nl-nl,Nederlands;es-es,Español;uk-ua,Українська;ru-ru,Русский'"`

This breaks the command due to: `django.core.exceptions.ImproperlyConfigured: The value for PARLER_LANGUAGES['defaults']['code'] ('en-us') does not exist in LANGUAGES`

I checked, and indeed removing those single quotes does indeed fix it.
Some guidance on what I should use for this would be much appreciated, thanks.
