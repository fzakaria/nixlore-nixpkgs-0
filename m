From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Mon, 13 Jul 2026 19:41:51 +0000
Message-ID: <541022.rc3573628035@nixpkgs.nixlore.dev>
In-Reply-To: <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3573628035
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -1,95 +1,112 @@
> [...]
> -
>    pythonRemoveDeps = [
>      "puremagic" # Only used as a fallback when magic is not installed
>    ];
>  
>    postPatch = ''
> +    ruamelYamlRequirement="$(
> +      sed -n "s/.*'ruamel.yaml \([^']*\)'.*/\1/p" setup.py

I'm confused. The requirement in setup.py is already checked. It also specifies `ruamel.yaml >= 0.17.22` so we should be able to use `python3Packages.ruamel-yaml`.
