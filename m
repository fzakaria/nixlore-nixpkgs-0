From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Mon, 20 Apr 2026 15:34:33 +0000
Message-ID: <506700.rc3111831146@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3111831146
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -41,448 +35,489 @@ lib.fix (
> [...]
> -  }@args:
> +  }:
> +  buildEnv (
> +    finalAttrs:
> +
> +    let
> +      withDocs = finalAttrs.withDocs or false;
> +      withSources = finalAttrs.withSources or false;

Thank you for the update!

Following the pattern we discussed, the typical approach here would be to pass with their default values (e.g., by inheriting from the set pattern parameters), and reference them as `finalAttrs.<attribute name>`.

Could you remind me of the reason here -- are you intentionally hiding the `withDoc` and `withSources` from the default `drvAttrs` while preserving the direct-passing overriding interface for compatibility purposes?
