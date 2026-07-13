From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Mon, 13 Jul 2026 18:34:50 +0000
Message-ID: <541022.rc3573201540@nixpkgs.nixlore.dev>
In-Reply-To: <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3573201540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -53,43 +54,54 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    yamllint
> -  ];
> +  dependencies =
> +    with python3Packages.overrideScope (
> +      _final: prev: {
> +        # Match Debian's version because ruamel.yaml output changes can break
> +        # `fdroid rewritemeta`.
> +        ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs (_oldAttrs: {

```suggestion
        ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs {
```
