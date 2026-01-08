From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: unify public attribute set and ast
Date: Thu, 08 Jan 2026 16:34:40 +0000
Message-ID: <478113.rc2673062582@nixpkgs.nixlore.dev>
In-Reply-To: <478113.patch.38cab2baa28a@nixpkgs.nixlore.dev>
References: <478113@nixpkgs.nixlore.dev> <478113.patch.38cab2baa28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478113#discussion_r2673062582
X-GitHub-Login: roberth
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

An `inherit (lib) types;` in the top section would be nicer for keeping the [diff without whitespace](https://github.com/NixOS/nixpkgs/pull/478113/changes?w=1) simple, and potentially even improve performance (probably not measurable, but one reason should be enough)
