From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: remove verify key for matrix.org
Date: Sat, 21 Nov 2026 16:22:49 +0000
Message-ID: <591067.rc4653640439@nixpkgs.nixlore.dev>
In-Reply-To: <591067.rc4653397658@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev> <591067.rc4653397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067#discussion_r4653640439
X-GitHub-Login: Ma27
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

Well this happens when TLS validation is turned off.
See https://github.com/element-hq/synapse/blob/de4c40cb3dec8580276cbf88f4d3f2a7bbe9049d/synapse/config/key.py#L343-L345 for when this is thrown.

And `federation_verify_certificates` defaults to true: https://github.com/element-hq/synapse/blob/v1.165.0/docs/usage/configuration/config_documentation.md?plain=1#L1245
