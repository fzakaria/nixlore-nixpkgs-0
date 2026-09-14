From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 23:12:48 +0000
Message-ID: <540351.rc4010404896@nixpkgs.nixlore.dev>
In-Reply-To: <540351.rc4009457595@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.rc4009457595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4010404896
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -12,22 +12,28 @@ let
> [...]
>    inherit (finalPackage) python;
>  
>    pythonEnv = python.buildEnv.override {
>      extraLibs = with python.pkgs; [
> -      (toPythonModule finalPackage)
> +      finalPackage
>        celery
> +      (gunicorn.overridePythonAttrs (old: {

Not sure how you mean that. gunicorn is deliberately not a dependency of the package.
Is overriding python again in the module fine for you?
