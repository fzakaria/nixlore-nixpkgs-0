From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: remove verify key for matrix.org
Date: Sat, 21 Nov 2026 19:22:21 +0000
Message-ID: <591067.rc4654560987@nixpkgs.nixlore.dev>
In-Reply-To: <591067.rc4653397658@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev> <591067.rc4653397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067#discussion_r4654560987
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1169,9 +1169,10 @@ in
>                    );
>                    default = [
>                      {
> +                      # https://matrix.org/_matrix/key/v2/server
>                        server_name = "matrix.org";
>                        verify_keys = {
> -                        "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
> +                        "ed25519:a_RXGa" = "l8Hft5qXKn1vfHrg3p4+W8gELQVo8N13JkluMfmn2sQ";

I think we should just mimick the default config:

https://element-hq.github.io/synapse/latest/usage/configuration/config_documentation.html?highlight=trusted_key_servers#trusted_key_servers:~:text=rejected%2E-,Default%20configuration

WDYT about adding nixos.org as an alternative homeserver for key lookups? I think trust in nixos/infra is there for nixos consumers anyway and it adds a bit more diversity.
