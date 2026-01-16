From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/mercury: handle team with external membership
Date: Fri, 16 Jan 2026 19:05:53 +0000
Message-ID: <478845.rc2699653316@nixpkgs.nixlore.dev>
In-Reply-To: <478845.patch.97fe4a07cba3@nixpkgs.nixlore.dev>
References: <478845@nixpkgs.nixlore.dev> <478845.patch.97fe4a07cba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478845#discussion_r2699653316
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/incremental/default.nix b/pkgs/test/haskell/incremental/default.nix
> @@ -32,8 +32,4 @@ let
>      previousIntermediates = temporary-full-build-with-incremental-output.intermediates;
>    }) temporary;
>  in
> -temporary-incremental-build.overrideAttrs (old: {
> -  meta = {

This is buggy code, it should do `meta = meta // {` and `maintainers = old.meta.maintainers ++ [ ... ]`.
