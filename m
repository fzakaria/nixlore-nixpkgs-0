From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: enable structuredAttrs
Date: Mon, 23 Mar 2026 15:10:31 +0000
Message-ID: <470402.rc2975684158@nixpkgs.nixlore.dev>
In-Reply-To: <470402.rc2617290664@nixpkgs.nixlore.dev>
References: <470402@nixpkgs.nixlore.dev> <470402.rc2617290664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470402#discussion_r2975684158
X-GitHub-Login: SFrijters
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

Sorry for not responding to this sooner; this PR was sitting at the bottom of my stack of patches to make `__structuredAttrs` work and since it did its job for my testing purposes I never got back to it. Are you planning on picking up your competing (and superior) PR in the near future? If you are I'll wait for that to land; if not I'll try to improve this one to move forward.
