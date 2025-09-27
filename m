From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:45:41 +0000
Message-ID: <438559.rc2384221050@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2384202059@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2384202059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384221050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,32 @@ let
> [...]
> +          options = [
> +            "--auto-fix"
> +            # Rule names can currently be looked up here:
> +            # https://github.com/nix-community/nixd/blob/main/libnixf/src/Basic/diagnostic.py
> +            # TODO: Remove the following and fix things.
> +            "--ignore=sema-unused-def-lambda-noarg-formal"
> +            "--ignore=sema-unused-def-lambda-witharg-arg"
> +            "--ignore=sema-unused-def-lambda-witharg-formal"

While that might be true, I opted to keep the comment as is for now. I think the "fix" part still applies, because there are plenty of cases that need to be fixed.

If we can't work around the other cases, then we might need to keep the rule with a different comment. Or we might explicit exceptions. Or.. I don't know - I would only make that judgement when we have actually investigated everything here.
