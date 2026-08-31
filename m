From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Mon, 31 Aug 2026 17:50:52 +0000
Message-ID: <517881.rc3896953718@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3741130329@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3741130329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3896953718
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -875,23 +891,48 @@ let
> [...]
> -        else if optionDecls != [ ] then
> +        # this may look like duplicate computations are performed, but testing
> +        # with a minimal NixOS config (defined below):
> +        #
> +        # 1. in 97.61% of cases, the above `all isOptionDecl decls` passes
> +        # 2. In 1.19% of the cases, there's only one decl and we short-circuit
> +        # 3. in another 1.19% of the cases, we have to loop again, to check if
> +        # any of the decls were options

Reran the test and updated the percentages.
