From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Wed, 02 Sep 2026 16:54:45 +0000
Message-ID: <550580.rc3916545722@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3916545722
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -166,6 +249,18 @@ in
> [...]
> +    assertions = [
> +      {
> +        assertion = !lib.any (funcName: lib.hasInfix " " funcName) (lib.attrNames cfg.shellFunctions);
> +        message = "Function names cannot have spaces.";
> +      }
> +      {
> +        assertion =
> +          !lib.any (funcName: lib.elem funcName invalidFunctionNames) (lib.attrNames cfg.shellFunctions);

```suggestion
          !lib.any (lib.flip lib.elem invalidFunctionNames) (lib.attrNames cfg.shellFunctions);
```
Ditto here.
