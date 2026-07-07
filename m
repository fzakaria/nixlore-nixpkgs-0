From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: modernize a bit
Date: Tue, 07 Jul 2026 19:37:44 +0000
Message-ID: <536566.rc3539175974@nixpkgs.nixlore.dev>
In-Reply-To: <536566.rc3536261546@nixpkgs.nixlore.dev>
References: <536566@nixpkgs.nixlore.dev> <536566.rc3536261546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536566#discussion_r3539175974
X-GitHub-Login: ethancedwards8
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

the build actually fails without, even if we use `env` or `makeFlags`:

> main module (k8s.io/minikube) does not contain package k8s.io/minikube/hack/benchmark/cpu_usage/auto_pause

Pretty sure this is because the buildGoModule has its own buildPhase. I think this is probably fine for now?
