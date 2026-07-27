From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix test expectations for the reload options
Date: Mon, 27 Jul 2026 11:45:23 +0000
Message-ID: <545732.rc3656757712@nixpkgs.nixlore.dev>
In-Reply-To: <545732.patch.35963724cf7b@nixpkgs.nixlore.dev>
References: <545732@nixpkgs.nixlore.dev> <545732.patch.35963724cf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545732#discussion_r3656757712
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/test.nix b/lib/services/test.nix
> @@ -91,10 +91,16 @@ let
> [...]
>    filterEval =
>      config:
>      lib.optionalAttrs (config ? process) {
> -      inherit (config) assertions warnings process;
> +      inherit (config) warnings;
> +      assertions = failures config.assertions;
> +      # Only `argv` is relevant here; `process` also carries the reload options.
> +      process = { inherit (config.process) argv; };

I think my goal with this test was to actually perform an exhaustive evaluation.
While I agree listing the assertions in the expected value would be excessive, having the `process` attributes all be evaluated and checked would be useful.

It is a bit unorthodox perhaps, so I'll propose a comment.
