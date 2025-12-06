From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix hardcoded source path
Date: Sat, 06 Dec 2025 12:51:29 +0000
Message-ID: <468402.rc2594826480@nixpkgs.nixlore.dev>
In-Reply-To: <468402.rc2594821073@nixpkgs.nixlore.dev>
References: <468402@nixpkgs.nixlore.dev> <468402.rc2594821073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468402#discussion_r2594826480
X-GitHub-Login: SFrijters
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

I just tried it and it looks like that one can be removed without issue, but the one that is used to add the CMake flag cannot have it removed without breaking the build (and one more remains further down in the file).
The setup all looks fairly complicated so I'd prefer to keep that kind of change out of this PR.
