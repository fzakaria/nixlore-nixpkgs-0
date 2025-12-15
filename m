From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 15 Dec 2025 12:48:57 +0000
Message-ID: <470774.rc2619296183@nixpkgs.nixlore.dev>
In-Reply-To: <470774.rc2619115272@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.rc2619115272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2619296183
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -37,14 +37,14 @@
> [...]
>    kotlin' = kotlin.overrideAttrs (oldAttrs: {
> -    version = "2.1.10";
> +    version = "2.2.20";
>      src = fetchurl {
>        url = oldAttrs.src.url;
> -      sha256 = "sha256-xuniY2iJgo4ZyIEdWriQhiU4yJ3CoxAZVt/uPCqLprE=";
> +      hash = "sha256-gfAmTJBztcu9s/+EGM8sXawHaHn8FW+hpkYvWlrMRCA=";
>      };

The original URL uses a template using `finalAttrs`, so since we are using a different version here, it's actually not the same URL 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/kotlin/default.nix#L15

Though currently `kotlin` is at `2.2.21`, we could probably just use that, but tbh I'd rather define the version here since the IDEs are pretty picky about the Kotlin version used, and this way nothing breaks if `kotlin` is updated.
