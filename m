From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Wed, 24 Jun 2026 23:55:17 +0000
Message-ID: <533770.rc3471005977@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc3470437622@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc3470437622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r3471005977
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -372,10 +372,104 @@ rec {
> [...]
> +      strict = derivationStrict drvAttrs;
> +      commonAttrs =
> +        drvAttrs
> +        // (
> +          if !drvAttrs ? outputs || outputs == defaultOutputs then
> +            {
> +              out = mkOutput "out";
> +            }

> If we add a new output, won't the `overrideAttrs` result in a new call to this function, thereby making it fine?

I think `oneOutputPackage.out.overrideAttrs { outputs = ["new" "out"]; }` would change behaviour – we’d go from getting the `out` output to the `new` one.
