From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 21:32:47 +0000
Message-ID: <597441.rc4806224302@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4806224302
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -811,14 +817,24 @@ let
> [...]
> +          type = lib.types.str;
> +          inherit (defaultAndText "accountKeyType" "ec256") default defaultText;
> +          description = ''
> +            Key type to use for ACME account private keys.
> +            For an up to date list of supported values check the --key-type option
> +            at <https://go-acme.github.io/lego/references/ref-flags/#lego-accounts-register>.
> +          '';
> +        };

Can be decided in the future, writing it down while it's on my mind:

Maybe we could default to `null` for `stateVersion == 27.05` and let Lego decide? To offload security and mass renewal choices to upstream.  
Right now they default to EC384.
