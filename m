From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Wed, 28 Oct 2026 10:00:59 +0000
Message-ID: <577983.rc4399201837@nixpkgs.nixlore.dev>
In-Reply-To: <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4399201837
X-GitHub-Login: karaolidis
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

`BASE_PATH` isn't supported. Assets 404 under a subpath because the UI is built for `/`. Is that intended? The PR description says the `__PATH_PREFIX__` handling was kept.
