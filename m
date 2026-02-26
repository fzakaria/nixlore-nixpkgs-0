From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox_4_5: init at 4.5.5
Date: Thu, 26 Feb 2026 11:38:07 +0000
Message-ID: <485109.rc2858543037@nixpkgs.nixlore.dev>
In-Reply-To: <485109.patch.0b17b78d01a8@nixpkgs.nixlore.dev>
References: <485109@nixpkgs.nixlore.dev> <485109.patch.0b17b78d01a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485109#discussion_r2858543037
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -165,6 +165,14 @@ in
> [...]
>  
> +    apiTokenPeppersFile = lib.mkOption {
> +      type = with lib.types; nullOr path;
> +      description = ''
> +        Path to a file containing the API_TOKEN_PEPPER that will be configured for the pepper_id with the id 1.
> +        This is required for netbox >= 4.5.
> +      '';
> +    };

It seems the official documentation recommends using their script to generate the pepper:

> Consider using the Python script at `$INSTALL_ROOT/netbox/generate_secret_key.py` to generate a pepper value.

https://netboxlabs.com/docs/netbox/configuration/required-parameters/#api_token_peppers

Is it currently possible to use this script with our NetBox package? Can we add a pointer in this description on how to generate that pepper?
