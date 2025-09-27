From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:44:33 +0000
Message-ID: <438559.rc2384219783@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2384205648@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2384205648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384219783
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,32 @@ let
> [...]
> +            "--auto-fix"
> +            # Rule names can currently be looked up here:
> +            # https://github.com/nix-community/nixd/blob/main/libnixf/src/Basic/diagnostic.py
> +            # TODO: Remove the following and fix things.
> +            "--ignore=sema-unused-def-lambda-noarg-formal"
> +            "--ignore=sema-unused-def-lambda-witharg-arg"
> +            "--ignore=sema-unused-def-lambda-witharg-formal"
> +            "--ignore=sema-unused-def-let"

I think there is actually quite a lot of redundant code that would be removed here. I think this would hit entire definitions of things, so that's a big potential to remove dead stuff that actually simplifies maintenance.
