From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Wed, 28 Oct 2026 20:51:49 +0000
Message-ID: <577983.rc4405953882@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4399201837@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4399201837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4405953882
X-GitHub-Login: kiriwalawren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +  disallowedReferences = [ python3 ];
> +
> +  # Migrations are looked up at the Docker image's install path in production
> +  postPatch = ''
> +    substituteInPlace apps/server/src/app/config/typeOrmConfig.ts \
> +      --replace-fail "/opt/app/apps/server/dist/database/migrations" \
> +                     "$out/lib/maintainerr/apps/server/dist/database/migrations"
> +  '';

I fixed this and added a test for it.
