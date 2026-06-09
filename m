From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Tue, 09 Jun 2026 17:11:44 +0000
Message-ID: <529086.rc3382510871@nixpkgs.nixlore.dev>
In-Reply-To: <529086.rc3382178929@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.rc3382178929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3382510871
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -1,43 +1,73 @@
> [...]
> +    versionCheckHook
> +    which
> +  ];
> +
> +  versionCheckProgramArg = "${placeholder "out"}/${python.sitePackages}";
> +
> +  preInstallCheck = ''
> +    versionCheckProgram="$(which ls)"

It's a trick to make `site-packages/<package name>-<version>.dist-info` appear in the output.
