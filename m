From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Thu, 02 Jul 2026 21:06:55 +0000
Message-ID: <533770.rc3516110504@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc3470437622@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc3470437622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r3516110504
X-GitHub-Login: llakala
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

I'd like to start by landing the function in its current form, and looking at optimizations like this later. There are definitely wins to be made, but they're likely to come at the cost of readability.
