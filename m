From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 15:25:39 +0000
Message-ID: <460603.rc2514652486@nixpkgs.nixlore.dev>
In-Reply-To: <460603.rc2514565808@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.rc2514565808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2514652486
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -254,11 +261,13 @@ stdenv.mkDerivation {
> [...]
>      };
>  
> -    machine-learning = immich-machine-learning;
> +    machine-learning = immich-machine-learning.override {
> +      immich = finalAttrs.finalPackage;
> +    };
> +    src = finalAttrs.src;
> +    web = web finalAttrs.src;

Do you mean inline it into the passthru block? I feel like it would be bad for readability to have one derivation in the middle of the other, but could do that of course.
I could also open another `let in` block after `finalAttrs:`, that way the function call for web wouldn't be necessary and the derivations would still be separate.
