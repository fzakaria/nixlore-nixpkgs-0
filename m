From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 21 Jun 2026 03:09:44 +0000
Message-ID: <517881.rc3447836939@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3388895211@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3388895211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3447836939
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -880,21 +880,32 @@ let
> [...]
> +        # 1. in most cases, `all isOptionDecl decls` passes (87.4% of the time
> +        # on my bench)
> +        # 2. if that doesn't pass, then it's very likely that there's only one
> +        # decl and we short-circuit (11.6%)
> +        # 3. in this remaining 1%, we have to loop again. to see if some (but
> +        # not all) of the decls are options
> +        # 4. we only pass the `any` and have to filter in 1 of the 65644 total
> +        # instances.

Done.
