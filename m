From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Thu, 25 Jun 2026 00:15:44 +0000
Message-ID: <533770.rc3471084631@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc3470437622@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc3470437622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r3471084631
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

I think the current behaviour is:

`oneOutputPackage.overrideAttrs { outputs = ["new" "out"]; }` → gives the `new` output of the new package

`oneOutputPackage.out.overrideAttrs { outputs = ["new" "out"]; }` → gives the `out` output of the new package

If we make `oneOutputPackage` identical to `oneOutputPackage.out`, then this can’t remain true. But I might be misunderstanding the status quo?
