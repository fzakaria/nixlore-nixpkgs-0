From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 23:26:55 +0000
Message-ID: <498942.rc2998218434@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc2997886396@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc2997886396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2998218434
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shelfmark.nix b/nixos/modules/services/misc/shelfmark.nix
> @@ -0,0 +1,147 @@
> [...]
> +        let
> +          ingestIsUnderState = lib.hasPrefix "/var/lib/shelfmark" cfg.ingestDir;
> +        in
> +        {
> +          DynamicUser = true;
> +          ExecStart = "${lib.getExe cfg.package} -b ${cfg.environment.FLASK_HOST}:${cfg.environment.FLASK_PORT}";
> +          StateDirectory = "shelfmark";
> +          ReadWritePaths = lib.optionals (!ingestIsUnderState) [ cfg.ingestDir ];

Agreed. Removed `ingestDir` and the related `ReadWritePaths`/tmpfiles plumbing. Users who need a custom download directory can set `environment.INGEST_DIR` and handle `ReadWritePaths` themselves.
