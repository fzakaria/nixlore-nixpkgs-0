From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: enable structuredAttrs
Date: Sun, 14 Dec 2025 16:22:35 +0000
Message-ID: <470402.rc2617290664@nixpkgs.nixlore.dev>
In-Reply-To: <470402.patch.5a5e4fe70bd8@nixpkgs.nixlore.dev>
References: <470402@nixpkgs.nixlore.dev> <470402.patch.5a5e4fe70bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470402#discussion_r2617290664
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

From PR  #432957's perspective, referencing from `finalAttrs.env.ignoreCollisions` is much less intuitive compared to `finalAttrs.ignoreCollisions`.

In addition, the custom `override` overrider is prone to be overridden by `callPackage`-provided `<pkg>.override` when defining a package, and should be replaced by `<pkg>.overrideAttrs`. Again, overriding `env.ignoreCollisions` is less intuitive than overriding `ignoreCollisions`.

Perl has powerful built-in JSON-parsing support, which we are using to parse `chosenOutputs` (currently stringified as the `pkgs` attribute). Why not parsing `$NIX_ATTRS_JSON_FILE`?

COI disclosure: I'm the author of competing PR:
- #434815
