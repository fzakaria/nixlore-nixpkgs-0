From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pay-respects: fix modules not building and strip api keys
Date: Tue, 31 Mar 2026 01:50:49 +0000
Message-ID: <505155.rc3013017031@nixpkgs.nixlore.dev>
In-Reply-To: <505155.patch.80d7a8f4b5cc@nixpkgs.nixlore.dev>
References: <505155@nixpkgs.nixlore.dev> <505155.patch.80d7a8f4b5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505155#discussion_r3013017031
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
> @@ -17,6 +17,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    cargoHash = "sha256-dCZGPIipSotcA7DT3VvTCYq8+DxWHi5cp/fwh/44Jwc=";
>  
> +  _DEF_PR_AI_API_KEY = "";
> +  _DEF_PR_AI_URL = "";
> +  _DEF_PR_AI_MODEL = "";
> +
> +  cargoBuildFlags = [ "-p pay-respects" "-p pay-respects-module-runtime-rules -p pay-respects-module-request-ai" ];
> +  cargoTestFlags = [ "-p pay-respects" "-p pay-respects-module-runtime-rules -p pay-respects-module-request-ai" ];

<del>This can be dropped, as the testFlags inherit the buildFlags.</del>
