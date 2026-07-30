From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.home-assistant-chip-wheels: fix cross compilation
Date: Thu, 30 Jul 2026 03:00:56 +0000
Message-ID: <547037.rc3679611385@nixpkgs.nixlore.dev>
In-Reply-To: <547037.patch.806660e79deb@nixpkgs.nixlore.dev>
References: <547037@nixpkgs.nixlore.dev> <547037.patch.806660e79deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547037#discussion_r3679611385
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -194,28 +153,34 @@ stdenv.mkDerivation rec {
> [...]
>    env.PIP_FIND_LINKS =
>      let
> -      dependencies = [
> +      # these packages are needed at build-time, so we need to pull them from pythonOnBuildForHost
> +      buildPythonPackages = python.pythonOnBuildForHost.pkgs;
> +      dependencies = with buildPythonPackages; [
> +        # these are also function arguments,
> +        # we use complete path because `with` would not shadow them

You could use
```nix
dependencies = lib.attrValues {
  inherit (python.pythonOnBuildForHost.pkgs)
    click
    ...;
};
```
