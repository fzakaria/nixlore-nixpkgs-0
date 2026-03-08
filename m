From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.26.0 -> 0.27.0
Date: Sun, 08 Mar 2026 17:19:37 +0000
Message-ID: <495393.rc2902146451@nixpkgs.nixlore.dev>
In-Reply-To: <495393.patch.1821e3d97468@nixpkgs.nixlore.dev>
References: <495393@nixpkgs.nixlore.dev> <495393.patch.1821e3d97468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495393#discussion_r2902146451
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -3,71 +3,48 @@
> [...]
>  
>    nativeBuildInputs = [
>      makeBinaryWrapper
>    ];
> +  nativeCheckInputs = runtimeDeps;
> +
> +  env = {
> +    CAESURA_NIX = "1";

I don't see any mention of this in the `caesura` source code. 

Found out that it has been replaced by `CAESURA_DETERMINISTIC_TESTS`, see [this commit](https://github.com/RogueOneEcho/caesura/commit/9267ae1e21b9cf2056ea37280160f94bfa09b16d)
