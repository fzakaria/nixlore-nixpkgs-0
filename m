From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Sat, 08 Aug 2026 08:02:05 +0000
Message-ID: <523872.rc3740300830@nixpkgs.nixlore.dev>
In-Reply-To: <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev> <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#discussion_r3740300830
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1958,10 +1970,9 @@ rec {
> [...]
>      candidates: pkg:
>      let
> -      outputs = builtins.filter (name: hasAttr name pkg) candidates;
> -      output = builtins.head outputs;
> +      outputs = filter (name: pkg ? ${name}) candidates;
>      in
> -    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${output};
> +    if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${head outputs};

Lgtm deferred head and avoided attr lookup
