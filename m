From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 20:39:45 +0000
Message-ID: <536604.rc3494575547@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3492542266@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3492542266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3494575547
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -3,84 +3,69 @@
> [...]
>  
> -      runHook postInstall
> -    '';
> +        runHook postInstall
> +      '';
>  
> -    inherit doCheck;
> +      doCheck = checkPhase != "";

This is actually required because the input `checkPhase` is not actually the same same semantically as stdenv's `checkPhase`. 

This builder's `checkPhase` is a fish script, that is used in stdenv's `checkPhase`.
