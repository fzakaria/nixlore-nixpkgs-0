From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] texlive: merge withDocs, tlDeps updates and remove texlive.combine from the documentation
Date: Sun, 24 May 2026 16:30:23 +0000
Message-ID: <523350.rc3294966715@nixpkgs.nixlore.dev>
In-Reply-To: <523350.patch.3a6bafbdf591@nixpkgs.nixlore.dev>
References: <523350@nixpkgs.nixlore.dev> <523350.patch.3a6bafbdf591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523350#discussion_r3294966715
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -41,448 +34,494 @@ lib.fix (
> [...]
> -          args
> -          // {
> -            requiredTeXPackages = ps: reqs ps ++ requiredTeXPackages ps;
> -            __fromCombineWrapper = false;
> -          }
> +
> +      postBuild = ''
> +        . "${./build-tex-env.sh}"

For overridability, better to not interpolate things like this, but set an attribute.
