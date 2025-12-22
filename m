From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 13:32:32 +0000
Message-ID: <467286.rc2639894224@nixpkgs.nixlore.dev>
In-Reply-To: <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.patch.fcdfa7b5d0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2639894224
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -374,141 +463,19 @@ in
>                      superuser = true;
>                      createrole = true;
>                      createdb = true;
> +                    connecion_limit = 5;
> +                    password = "SCRAM-SHA-256$4096:SZEJF5Si4QZ6l4fedrZZWQ==$6u3PWVcz+dts+NdpByPIjKa4CaSnoXGG3M2vpo76bVU=:WSZ0iGUCmVtKYVvNX0pFOp/60IgsdJ+90Y67Eun+QE0=";

The hash is an example for setting a hashed password (in this case "password"). I wanted to leave in this example as a representative of setting string options and also as the preferred way to configure passwords because all other alternatives are just less secure.

There is currently no tool to make these hashes, except using Postgres itself. I personally have a python script to make these in production.
