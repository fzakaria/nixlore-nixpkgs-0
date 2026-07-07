From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: modernize a bit
Date: Tue, 07 Jul 2026 15:18:22 +0000
Message-ID: <536566.rc3537625425@nixpkgs.nixlore.dev>
In-Reply-To: <536566.rc3536261546@nixpkgs.nixlore.dev>
References: <536566@nixpkgs.nixlore.dev> <536566.rc3536261546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536566#discussion_r3537625425
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
> @@ -49,26 +53,43 @@ buildGoModule (finalAttrs: {
> [...]
>  
>    buildPhase = ''
> +    runHook preBuild
> +
>      make COMMIT=${finalAttrs.src.rev}
> +
> +    runHook postBuild
>    '';

`env.COMMIT = finallAttrs.src.erv` should work; good idea @Sigmanificient, as it make the buildPhase obsolete and allow to use the standard one.
Mind giving that a try, @ethancedwards8?
