From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Mon, 16 Feb 2026 22:39:56 +0000
Message-ID: <475836.rc2814267447@nixpkgs.nixlore.dev>
In-Reply-To: <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2814267447
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
> @@ -19,9 +19,12 @@ in
>    meta.maintainers = with lib.maintainers; [ defelo ];
>  
>    nodes.seed = {
> +    virtualisation.credentials = {
> +      "xyz.radicle.node.secret".source = "${seed-ssh-keys.snakeOilEd25519PrivateKey}";
> +    };
> +
>      services.radicle = {

This test seems not to pass, but I'm not sure if this failure is related to my changes. Will investigate.
