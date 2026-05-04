From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide access to finalPackage via finalAttrs
Date: Mon, 04 May 2026 14:39:44 +0000
Message-ID: <516099.rc3182326550@nixpkgs.nixlore.dev>
In-Reply-To: <516099.rc3178347200@nixpkgs.nixlore.dev>
References: <516099@nixpkgs.nixlore.dev> <516099.rc3178347200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516099#discussion_r3182326550
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -155,10 +155,14 @@ let
> [...]
> -  buildMavenPackage finalAttrs
> +let
> +  finalPackage =
> +    if !lib.isFunction fnOrAttrs then
> +      buildMavenPackage fnOrAttrs
> +    else
> +      let
> +        finalAttrs = fnOrAttrs (finalAttrs // { inherit finalPackage; });

Okay, I had seen these ideas of overlays and fixed points before, but had not read through `lib/fixed-points.nix` until today.  So I think this makes sense, but probably better to get an approval from someone with a deeper understanding of these things.  :)
