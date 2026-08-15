From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNu: check using nushell's nu-check built-in
Date: Sat, 15 Aug 2026 14:16:18 +0000
Message-ID: <526412.rc3789525393@nixpkgs.nixlore.dev>
In-Reply-To: <526412.patch.772d673fc0f7@nixpkgs.nixlore.dev>
References: <526412@nixpkgs.nixlore.dev> <526412.patch.772d673fc0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526412#discussion_r3789525393
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -876,12 +881,21 @@ rec {
> [...]
> +        inherit interpreter;
> +      } "nu-check-wrapper" "def main [path] { nu-check --debug $path }";
> +    in
>      if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
> -      makeScriptWriter (
> -        argsOrScript // { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; }
> -      ) name
> +      makeScriptWriter (argsOrScript // { inherit interpreter check; }) name

Imo this is better since it allows user to overwrite the check.

```suggestion
      makeScriptWriter ({ inherit check; } // argsOrScript // { inherit interpreter; }) name
```
