From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Tue, 17 Nov 2026 18:16:19 +0000
Message-ID: <533770.rc4603844256@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc4600629737@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc4600629737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r4603844256
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -377,10 +377,104 @@ rec {
> [...]
> +      ...
> +    }:
> +    let
> +      strict = derivationStrict drvAttrs;
> +      commonAttrs =
> +        drvAttrs
> +        // (
> +          if !drvAttrs ? outputs || outputs == defaultOutputs then

The idea is to avoid the list comparison for most cases, although I haven't profiled.
