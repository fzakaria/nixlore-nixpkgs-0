From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: expose callPackage
Date: Fri, 31 Oct 2025 09:12:45 +0000
Message-ID: <457116.rc2480646007@nixpkgs.nixlore.dev>
In-Reply-To: <457116.rc2480554956@nixpkgs.nixlore.dev>
References: <457116@nixpkgs.nixlore.dev> <457116.rc2480554956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457116#discussion_r2480646007
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -600,7 +600,7 @@ let
>                  callPackage = newScope (scope // this.pkgs);
>                };
>              in
> -            import ./ext.nix newSelf newSuper;
> +            (import ./ext.nix newSelf newSuper) // { inherit (newSuper) callPackage; };

Makes sense! I've initially decided here, because it was nearer to its definition, but I didn't think about overriding.
