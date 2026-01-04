From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 14:29:17 +0000
Message-ID: <476644.rc2659705053@nixpkgs.nixlore.dev>
In-Reply-To: <476644.patch.7874c5b0c3c1@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev> <476644.patch.7874c5b0c3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659705053
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
> @@ -55,7 +56,13 @@ buildPythonPackage {
> [...]
>  
> -  patches = [ ./dont-compile-frontend.patch ];
> +  patches = [
> +    ./dont-compile-frontend.patch
> +    (fetchpatch2 {
> +      url = "https://github.com/beancount/fava/pull/2176/commits/a4e3eb624b989edf89f3eccbda8560b7ebeeffec.patch?full_index=1";
> +      hash = "sha256-hkyT+jMhAvyTMIMPSKodhjpozY4tGoFbKJnmF1SG17o=";
> +    })

Please vendor this patch

From https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches:
> *When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.*

- https://github.com/NixOS/nixpkgs/issues/476406
