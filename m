From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix hardcoded source path
Date: Sat, 06 Dec 2025 12:41:36 +0000
Message-ID: <468402.rc2594821073@nixpkgs.nixlore.dev>
In-Reply-To: <468402.patch.9c9668ade470@nixpkgs.nixlore.dev>
References: <468402@nixpkgs.nixlore.dev> <468402.patch.9c9668ade470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468402#discussion_r2594821073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -293,7 +293,7 @@ effectiveStdenv.mkDerivation {
>    cudaPropagateToOutput = "cxxdev";
>  
>    postUnpack = optionalString buildContrib ''
> -    cp --no-preserve=mode -r "${contribSrc}/modules" "$NIX_BUILD_TOP/source/opencv_contrib"
> +    cp --no-preserve=mode -r "${contribSrc}/modules" "$NIX_BUILD_TOP/${src.name}/opencv_contrib"

TIL `$NIX_BUILD_TOP` exists... Can we just change these to relative paths?
