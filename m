From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sat, 21 Feb 2026 11:09:10 +0000
Message-ID: <492722.rc2836091141@nixpkgs.nixlore.dev>
In-Reply-To: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r2836091141
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -160,16 +159,12 @@ in
> [...]
>            The packaged signing keys from {option}`services.guix.package`.
>          '';
>          example = lib.literalExpression ''
> -          options.services.guix.substituters.authorizedKeys.default ++ [
> +          [
>              (builtins.fetchurl {
>                url = "https://guix.example.com/signing-key.pub";
>              })

Why not change this to something more idiomatic? This will not evaluate in pure mode.
