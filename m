From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 16:14:01 +0000
Message-ID: <537261.rc3520958884@nixpkgs.nixlore.dev>
In-Reply-To: <537261.patch.084023c72af0@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev> <537261.patch.084023c72af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#discussion_r3520958884
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -370,6 +371,20 @@ in
> [...]
> +      description = ''
> +        Name -> source file path. Exposed to the unit via LoadCredential and
> +        readable inside the service at /run/credentials/matrix-authentication-service.service/<name>.
> +      '';
> +      example = ''
> +        services.matrix-authentication-service.credentials."synapse-secret" = "/run/agenix/synapse-shared";
> +        services.matrix-authentication-service.settings.matrix.secret_file =
> +          "/run/credentials/matrix-authentication-service.service/synapse-secret";

Semantically this field is supposed to contain an example value this option may have (also "Can be any nix value that evaluates." according to the docblock of `mkOption`).

While it looks OK in the manual, I'm not sure if this breaks some weird assumption in some tool consuming this metadata.
Hence my proposal would be to move this code-snippet into the description.
