From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 17:16:36 +0000
Message-ID: <438559.rc2384251639@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2384202059@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2384202059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384251639
X-GitHub-Login: MattSturgeon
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

I'd probably suggest something like

> TODO: fix where appropriate
> NOTE: sometimes unused function args are intended

...it does feel like such a TODO could easily get stale, but no more than the current "FIX" comment, IMO.

However, I don't feel strongly: I'm happy just knowing that you're aware of the nuance.
