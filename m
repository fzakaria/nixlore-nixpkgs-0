From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Wed, 24 Jun 2026 20:48:59 +0000
Message-ID: <523872.rc3470198680@nixpkgs.nixlore.dev>
In-Reply-To: <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev> <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#discussion_r3470198680
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1966,10 +1970,9 @@ rec {
> [...]
>      candidates: pkg:
>      let
> -      outputs = builtins.filter (name: hasAttr name pkg) candidates;
> -      output = builtins.head outputs;
> +      outputs = builtins.filter (name: pkg ? ${name}) candidates;
>      in
> -    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${output};
> +    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${builtins.head outputs};

Already inherited at the top of the file.
