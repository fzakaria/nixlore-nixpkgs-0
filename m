From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 18:00:30 +0000
Message-ID: <506700.rc3053222675@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3053222675
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -42,447 +36,487 @@ lib.fix (
> [...]
> -              otherOutputs.tex or [ ]
> -              ++ lib.optionals withDocs (otherOutputs.texdoc or [ ])
> -              ++ lib.optionals withSources (otherOutputs.texsource or [ ])
> +      passthru = {
> +        requiredTeXPackages = args.requiredTeXPackages or (ps: [ ps.scheme-infraonly ]);
> +        __fromCombineWrapper = args.__fromCombineWrapper or false;
> +        __extraName = args.__extraName or false;
> +        __extraVersion = args.__extraVersion or false;

We should not shadow the direct-passing arguments with `passthru` arguments, unless we are making extremely hacky monkey patchs.
