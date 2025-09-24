From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_18: 18rc1 -> 18.0
Date: Wed, 24 Sep 2025 20:56:25 +0000
Message-ID: <445730.rc2377061009@nixpkgs.nixlore.dev>
In-Reply-To: <445730.patch.f797efcfe812@nixpkgs.nixlore.dev>
References: <445730@nixpkgs.nixlore.dev> <445730.patch.f797efcfe812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445730#discussion_r2377061009
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/anonymizer.nix b/nixos/tests/postgresql/anonymizer.nix
> @@ -16,7 +16,7 @@ let
>        nodes.machine =
>          { pkgs, ... }:
>          {
> -          environment.systemPackages = [ pkgs.pg-dump-anon ];
> +          environment.systemPackages = [ (pkgs.pg-dump-anon.override { postgresql = package; }) ];

Oops, nice catch!
