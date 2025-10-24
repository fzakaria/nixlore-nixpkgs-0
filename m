From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 21:58:20 +0000
Message-ID: <455362.rc2462108134@nixpkgs.nixlore.dev>
In-Reply-To: <455362.rc2462107782@nixpkgs.nixlore.dev>
References: <455362@nixpkgs.nixlore.dev> <455362.rc2462107782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362#discussion_r2462108134
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -39,9 +39,11 @@ let
> [...]
>          result
>      )
> -    // lib.optionalAttrs (f ? override) {
> +    // {
>        # Support overriding `f` itself, e.g. `buildPythonPackage.override { }`.
>        # Ensure `makeOverridablePythonPackage` is applied to the result.
> +      # N.B. We have to add this unconditionally since checking for f ? override
> +      # forces f which may not always eval successfully when computing __spliced.


Also, I'm curious if the following pattern would preserve laziness:
```nix
// {
  ${if f ? override then "override" else null} = lib.mirrorFunctionArgs ...
}
```
(Although I'm **not** suggestion we actually commit that; I'm just curious how it would behave.)
