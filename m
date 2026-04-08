From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 17:57:16 +0000
Message-ID: <506700.rc3053206318@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3053206318
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -42,447 +36,487 @@ lib.fix (
> [...]
> +      withDocs = finalAttrs.withDocs or false;
> +      withSources = finalAttrs.withSources or false;
> +
> +      ### texlive.combine backward compatibility
> +      __combine = finalAttrs.__combine or args.__combine or false;
> +      __fromCombineWrapper = finalAttrs.__fromCombineWrapper or args.__fromCombineWrapper or false;
> +      __extraName = finalAttrs.__extraName or args.__extraName or false;
> +      __extraVersion = finalAttrs.__extraVersion or args.__extraVersion or false;

These lines shadow the default values in the set pattern, which is quite confusing.

For example, the set pattern seems to suggest that `__extraName` defaults to `"combind"`, but here you override the default as `false`.
