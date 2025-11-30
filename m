From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sun, 30 Nov 2025 17:37:24 +0000
Message-ID: <459254.rc2574324312@nixpkgs.nixlore.dev>
In-Reply-To: <459254.r3521874685@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.r3521874685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r2574324312
X-GitHub-Login: Ma27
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

I'm not sure I understand the intention behind the diff here. Can you elaborate, please?
