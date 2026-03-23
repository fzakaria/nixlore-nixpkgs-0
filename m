From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: enable structuredAttrs
Date: Mon, 23 Mar 2026 15:22:39 +0000
Message-ID: <470402.rc2975757360@nixpkgs.nixlore.dev>
In-Reply-To: <470402.rc2617290664@nixpkgs.nixlore.dev>
References: <470402@nixpkgs.nixlore.dev> <470402.rc2617290664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470402#discussion_r2975757360
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -88,30 +88,37 @@ lib.makeOverridable (
> [...]
> +            ignoreCollisions
> +            checkCollisionContents
> +            ignoreSingleFileOutputs
> +            manifest
> +            ;
> +          pathsToLinkJSON = builtins.toJSON pathsToLink;
> +          extraPathsFrom = toString (lib.optional includeClosures (writeClosure pathsForClosure));
> +        };

@philiptaron completed the tests for the depending PR #432957, and he is planning to merge it soon. (Reviews are appreciated!)

As PR #434815 is working, I should be able to integrate it with Philip's tests after PR #432957 lands.
