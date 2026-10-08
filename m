From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-chain: un-vendor libz, enable __structuredAttrs
Date: Thu, 08 Oct 2026 21:06:19 +0000
Message-ID: <571546.rc4224132147@nixpkgs.nixlore.dev>
In-Reply-To: <571546.rc4224052482@nixpkgs.nixlore.dev>
References: <571546@nixpkgs.nixlore.dev> <571546.rc4224052482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571546#discussion_r4224132147
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -22,9 +25,16 @@ rustPlatform.buildRustPackage {
>  
>    cargoHash = "sha256-0Ur80eIKQIsM5vyIt+9YpFufHTk97+T+KXoAkJE90Ag=";
>  
> +  env = {
> +    LIBZ_SYS_STATIC = 0;
> +  };

Ah, sorry, this started out with more than one library (`libgit2`) and I didn't flatten this when I removed that one.
