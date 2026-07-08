From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_*: set strictDeps for withPackages/JIT
Date: Wed, 08 Jul 2026 21:06:18 +0000
Message-ID: <533324.rc3547247526@nixpkgs.nixlore.dev>
In-Reply-To: <533324.patch.f9fa41bfe9b9@nixpkgs.nixlore.dev>
References: <533324@nixpkgs.nixlore.dev> <533324.patch.f9fa41bfe9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533324#discussion_r3547247526
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -679,14 +679,17 @@ let
> [...]
> +          postBuild =
> +            let
> +              args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
> +            in
> +            ''
> +              wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
> +            '';
> +        };

This introduced a regression in https://github.com/NixOS/nixpkgs/issues/539578. I believe `postBuild` should not be in `derivationArgs`.

Fix in #539717.
