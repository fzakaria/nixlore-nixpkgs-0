From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Thu, 01 Jan 2026 10:31:29 +0000
Message-ID: <475836.rc2656251577@nixpkgs.nixlore.dev>
In-Reply-To: <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2656251577
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -58,165 +64,192 @@ let
> [...]
> +
> +      nodes = {
> +        seed =
> +          { pkgs, config, ... }:
> +          {
> +            imports = [ commonHostConfig ];
> +
> +            systemd.services.creds = pkgs.lib.attrsets.optionalAttrs encryptPrivateKey {

This is a service which runs before the radicle service and sets up an encrypted credential... I had also tried running the systemd-creds command from the test script but this ended up being more straightforward for a few reasons.
