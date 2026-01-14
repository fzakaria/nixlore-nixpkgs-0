From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Wed, 14 Jan 2026 21:36:05 +0000
Message-ID: <480141.rc2692138674@nixpkgs.nixlore.dev>
In-Reply-To: <480141.patch.cd60f55468ae@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.patch.cd60f55468ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2692138674
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -99,6 +99,11 @@ let
>              "sema-unused-def-let"
>              # Keep this rule, because we have `lib.or`.
>              "or-identifier"
> +            # we have a lot of overridden builtins
> +            "sema-primop-removed-prefix"
> +            "sema-primop-overridden"
> +            "sema-constant-overridden"
> +            "sema-primop-unknown"

For context, nixd added some of these diagnostics _at our request_. See https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3371748672 and related discussion.

I'm fine having these be initially disabled, especially given there are some outstanding issues,[^1] but maybe the comment should be phrased more like a TODO/FIXME?

[^1]: [#750](https://github.com/nix-community/nixd/pull/750), [#761](https://github.com/nix-community/nixd/issues/761), [#762](https://github.com/nix-community/nixd/issues/762)
