From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: expose callPackage
Date: Fri, 31 Oct 2025 08:47:42 +0000
Message-ID: <457116.rc2480554956@nixpkgs.nixlore.dev>
In-Reply-To: <457116@nixpkgs.nixlore.dev>
References: <457116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457116#discussion_r2480554956
X-GitHub-Login: wolfgangwalther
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

I think I'd prefer an `inherit (super) callPackage` in `ext.nix`, because that would prevent silent overriding *if* it should be defined there as well (?)
