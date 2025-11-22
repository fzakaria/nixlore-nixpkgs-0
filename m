From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Sat, 22 Nov 2025 00:02:30 +0000
Message-ID: <462287.rc2551320707@nixpkgs.nixlore.dev>
In-Reply-To: <462287.rc2551237980@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.rc2551237980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2551320707
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,232 @@
> [...]
> +      description = "The group to run the service as.";
> +    };
> +
> +    credentials = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.path;
> +      default = { };
> +      example = {
> +        CREDS_KEY = /run/secrets/creds_key;

Hold on, do they? My use case originally when I wrote this was to use sops-nix (thus the /run/secrets). IIRC, this impl will just result in the env variables pointing to the decrypted sops paths, which doesn't put the secrets into the nix store. Correct me if I'm wrong though
