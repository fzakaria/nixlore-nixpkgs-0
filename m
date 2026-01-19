From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: unify public attribute set and ast
Date: Mon, 19 Jan 2026 12:22:44 +0000
Message-ID: <478113.rc2704550656@nixpkgs.nixlore.dev>
In-Reply-To: <478113.rc2673062582@nixpkgs.nixlore.dev>
References: <478113@nixpkgs.nixlore.dev> <478113.rc2673062582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478113#discussion_r2704550656
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -87,7 +87,7 @@ let
>      {
>        inherit name payload;
>        wrappedDeprecationMessage = makeWrappedDeprecationMessage payload;
> -      type = outer_types.types.${name};
> +      type = lib.types.${name};

inheriting partially solves a performance problem.
Because everything is in a `rec` that makes it confusing whether a variable comes from the top level `let` or the `rec` 

I would rather remove the `rec` and make everything use the `inherit` bindings. But i think this needs a second PR.
