From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_background: init at 1.5
Date: Tue, 23 Dec 2025 19:23:34 +0000
Message-ID: <473630.rc2644081875@nixpkgs.nixlore.dev>
In-Reply-To: <473630.patch.fc99816dc69a@nixpkgs.nixlore.dev>
References: <473630@nixpkgs.nixlore.dev> <473630.patch.fc99816dc69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473630#discussion_r2644081875
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_background.nix b/pkgs/servers/sql/postgresql/ext/pg_background.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "pg_background";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9fW5wHdo9r5fLwU8zN2EEVSWxa+7q2qMjPpMo6iCavg=";
> +  };
> +
> +  meta = {
> +    description = "PRun PostgreSQL Commands in Background Workers";
> +    homepage = "https://github.com/vibhorkum/pg_background";

Since upstream is using GitHub releases, we can add `meta.changelog` here, which will provide a link to it when auto-update PRs are created:


```suggestion
    homepage = "https://github.com/vibhorkum/pg_background";
    changelog = "https://github.com/vibhorkum/pg_background/releases/tag/v${finalAttrs.version}";
```
