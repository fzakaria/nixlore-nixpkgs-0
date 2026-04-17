From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Fri, 17 Apr 2026 19:02:01 +0000
Message-ID: <510555.rc3102628124@nixpkgs.nixlore.dev>
In-Reply-To: <510555.rc3099347887@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev> <510555.rc3099347887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#discussion_r3102628124
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -208,6 +212,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      bash script/generate-licenses
>    '';
>  
> +  preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    export LD_LIBRARY_PATH="${lib.makeLibraryPath [

Yeah I think removing upstream's cargo config entirely (as we have now) is the more future proof solution. This isn't the first time that their linker settings have messed up our build. 😅
