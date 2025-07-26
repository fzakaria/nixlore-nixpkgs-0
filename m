From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccid: fix installCheckPhase on darwin, use fetchFromGitHub
Date: Sat, 26 Jul 2025 19:00:37 +0000
Message-ID: <428170.rc2233178202@nixpkgs.nixlore.dev>
In-Reply-To: <428170.rc2232838415@nixpkgs.nixlore.dev>
References: <428170@nixpkgs.nixlore.dev> <428170.rc2232838415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428170#discussion_r2233178202
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
> @@ -69,17 +69,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> +  installCheckPhase =
> +    let
> +      platform = if stdenv.hostPlatform.isLinux then "Linux" else "MacOS";
> +    in
> +    ''

Thanks for the review! Indeed, we should add a Linux / Darwin check here :)
