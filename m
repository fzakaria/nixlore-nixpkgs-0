From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Mon, 13 Jul 2026 18:08:34 +0000
Message-ID: <541022.rc3573030858@nixpkgs.nixlore.dev>
In-Reply-To: <541022.rc3572958559@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.rc3572958559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3573030858
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -53,37 +53,46 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    yamllint
> -  ];
> +  dependencies =
> +    with python3Packages.overrideScope (
> +      _final: prev: {
> +        # fdroidserver 2.4.5 requires ruamel.yaml < 0.17.22. Remove this override
> +        # after updating to a release containing https://gitlab.com/fdroid/fdroidserver/-/commit/5887c5e8dbcf01f15ee67f108eed04b81bfd31c5.
> +        ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs (oldAttrs: {

The good reason is that the ruamel-yaml always changes its output format and if we don't pin the version fdroid rewritemeta doesn't work properly.
