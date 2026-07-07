From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: modernize a bit
Date: Tue, 07 Jul 2026 12:05:35 +0000
Message-ID: <536566.rc3536261546@nixpkgs.nixlore.dev>
In-Reply-To: <536566.patch.7885989077ca@nixpkgs.nixlore.dev>
References: <536566@nixpkgs.nixlore.dev> <536566.patch.7885989077ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536566#discussion_r3536261546
X-GitHub-Login: Sigmanificient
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

Couldn't that be done via `makeFlags`? or `env` otherwise? :o
