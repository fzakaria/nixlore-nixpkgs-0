From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 14:50:17 +0000
Message-ID: <536604.rc3492584208@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3492542266@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3492542266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3492584208
X-GitHub-Login: HigherOrderLogic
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

I dont think so. I was just following the previous implementation for this part. 

However, the provided `checkPhase` is wrapped below this line, so if plugins do not provide `checkPhase`, or provide an empty string, then the wrapped `checkPhase` should be a no-op and nothing would happen during check phase.
