From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: Include only jax.*
Date: Sat, 02 May 2026 20:56:48 +0000
Message-ID: <513477.rc3177213085@nixpkgs.nixlore.dev>
In-Reply-To: <513477.rc3149255028@nixpkgs.nixlore.dev>
References: <513477@nixpkgs.nixlore.dev> <513477.rc3149255028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513477#discussion_r3177213085
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -52,6 +53,15 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-/RCihrjONN/+QwyQRNEmlIa7JsCLzz+SkBe5sd+ThgU=";
>    };
>  
> +  patches = [
> +    # setup.py: Include only jax.* in the built wheel
> +    # https://github.com/jax-ml/jax/pull/37182
> +    (fetchpatch {
> +      url = "https://github.com/jax-ml/jax/commit/cb5a91780f84f124090d8f94e99c8771e87590f6.patch";

That’s the merge commit (which also works), but the patch itself is still jax-ml/jax@cb5a91780f84f124090d8f94e99c8771e87590f6, so no change is needed.
