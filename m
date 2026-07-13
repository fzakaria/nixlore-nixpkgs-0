From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 12:12:22 +0000
Message-ID: <541027.rc3570514623@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3570391108@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3570391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3570514623
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -73,8 +75,10 @@ buildGoModule (finalAttrs: {
> [...]
>  
> -    # copy for go:embed in internal/server/ui_embed.go
> -    cp -r ${finalAttrs.passthru.ui}/ui_dist internal/server/
> +    ${lib.optionalString withUi ''
> +      # copy for go:embed in internal/server/ui_embed.go
> +      cp -r ${finalAttrs.passthru.ui}/ui_dist internal/server/
> +    ''}
>    '';

I applied the suggestion but it doesn't make sense. (even the syntax isn't correct).
And I can't understand what was meant.
