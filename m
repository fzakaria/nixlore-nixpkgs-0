From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Sun, 26 Jul 2026 15:44:23 +0000
Message-ID: <541022.rc3652845682@nixpkgs.nixlore.dev>
In-Reply-To: <541022.rc3616010575@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.rc3616010575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3652845682
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -1,31 +1,44 @@
> [...]
>  
> -python3Packages.buildPythonApplication (finalAttrs: {
> +let
> +  pythonPackages = python3Packages.overrideScope (
> +    _final: prev: {
> +      # Match Debian Trixie's version because ruamel.yaml output changes can break
> +      # `fdroid rewritemeta`.
> +      ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs {

@dotlambda if you are fine with keeping this around as @mdaniels5757 mentions then I will keep it that way, otherwise I will try to find a different way of doing it.
