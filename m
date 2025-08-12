From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: 4.2.0 -> 5.0.0
Date: Tue, 12 Aug 2025 12:03:37 +0000
Message-ID: <432783.rc2269624121@nixpkgs.nixlore.dev>
In-Reply-To: <432783.patch.1ae91b3155da@nixpkgs.nixlore.dev>
References: <432783@nixpkgs.nixlore.dev> <432783.patch.1ae91b3155da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432783#discussion_r2269624121
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -46,8 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
>    doCheck = true;
>  
>    # Extract the version by matching the tag's prefix.
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
> +  passthru = {
> +    tests.simple =
> +      runCommand "${finalAttrs.meta.mainProgram}-test" { }

For one, use versionCheckHook instead

Two, don't use mainProgram like this
