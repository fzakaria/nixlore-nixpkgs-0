From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_background: init at 1.5
Date: Tue, 23 Dec 2025 19:25:35 +0000
Message-ID: <473630.rc2644086710@nixpkgs.nixlore.dev>
In-Reply-To: <473630.patch.fc99816dc69a@nixpkgs.nixlore.dev>
References: <473630@nixpkgs.nixlore.dev> <473630.patch.fc99816dc69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473630#discussion_r2644086710
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_background.nix b/pkgs/servers/sql/postgresql/ext/pg_background.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "vibhorkum";
> +    repo = "pg_background";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9fW5wHdo9r5fLwU8zN2EEVSWxa+7q2qMjPpMo6iCavg=";
> +  };
> +

Currently the build is failing with `fatal error: 'openssl/ssl.h' file not found`. I assume you'll need to add `openssl` as `buildInputs`.


```suggestion
  };

  buildInputs = [
    openssl
  ];
  
```

You can test the build locally with `nix-build -A postgresqlPackages.pg_background`.
