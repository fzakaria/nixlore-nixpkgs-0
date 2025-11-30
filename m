From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sun, 30 Nov 2025 17:49:20 +0000
Message-ID: <459254.rc2574356841@nixpkgs.nixlore.dev>
In-Reply-To: <459254.rc2574324312@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.rc2574324312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r2574356841
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
> @@ -11,12 +11,11 @@ let
> [...]
> -      composerNoPlugins ? finalAttrs.composerNoPlugins or true,
> -      composerNoScripts ? finalAttrs.composerNoScripts or true,
> -      composerStrictValidation ? finalAttrs.composerStrictValidation or true,
> +      composerLock ? null,
> +      composerNoDev ? true,
> +      composerNoPlugins ? true,
> +      composerNoScripts ? true,
> +      composerStrictValidation ? true,

This is the part that I don't really understand either very much and I wish I could have a bit of help, some kind of directions, on what are the best practices with these parameters.
