From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Fri, 17 Oct 2025 15:48:08 +0000
Message-ID: <452228.rc2440442683@nixpkgs.nixlore.dev>
In-Reply-To: <452228.rc2437997031@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev> <452228.rc2437997031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#discussion_r2440442683
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
> @@ -43,14 +46,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>        binary-eater
>        m1dugh
>      ];
> -    platforms = [
> -      "aarch64-linux"
> -      "x86_64-linux"
> -    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Right – but when it’s purely a generic style matter with no functional difference and no specific reason to prefer one or the other in a particular case, and there’s not consensus or a written guideline, even a non‐blocking review can lead to debate on whether it would be an improvement or not. That’s why the guideline says to not comment on them – it’s better to have these debates once to establish a consistent guideline, or leave them to individual contributor preference otherwise. The alternative is people getting a review on one PR asking them to do it one way, and a review on another PR asking them to do it another way, which is frustrating for contributors. (I personally prefer to avoid `with` entirely, but I’m agnostic as to what the guideline should be one way or the other in this case, or whether we should have one at all.)
