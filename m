From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Fri, 30 Oct 2026 04:08:02 +0000
Message-ID: <579319.rc4420351553@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419540822@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419540822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4420351553
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  versionCheckHook,
> +
> +  foundationdb,
> +  stalwart-migrate,
> +  cacert,
> +
> +  withFoundationDb ? false,
> +  withEnterprise ? true,

> Shall we use the same flag as stalwart it self? stalwartEnterprise

I think it reads better as-is and keep consistent with other variable

> Also why does it default to true?

upstream compiles the default variant with `enterprise` [1,2]. Makes sense to keep with this pattern to avoid confusion.

[1] https://github.com/stalwartlabs/stalwart-migrate/tree/v1.0.3#installation

[2] https://github.com/stalwartlabs/stalwart-migrate/blob/v1.0.3/.github/scripts/build-release.sh#L24
