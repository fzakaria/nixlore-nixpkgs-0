From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Fri, 30 Oct 2026 12:30:58 +0000
Message-ID: <579319.rc4423619312@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419561631@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419561631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4423619312
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    "sqlite"
> +    "postgres"
> +    "mysql"
> +    "s3"
> +    "azure"
> +    "redis"
> +  ]
> +  ++ lib.optionals withFoundationDb [ "foundation" ]

Huh https://stalw.art/compare/ says otherwise, I think we should enable it by default, so we could build one less variant. Upstream choose to not since it would add a runtime dependency that may not be present on many users' machines, but that's not a problem for us.
