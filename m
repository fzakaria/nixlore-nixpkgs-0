From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Fri, 17 Apr 2026 14:46:03 +0000
Message-ID: <510555.rc3101150462@nixpkgs.nixlore.dev>
In-Reply-To: <510555.rc3099347887@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev> <510555.rc3099347887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#discussion_r3101150462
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

Unfortunately I couldn't complete the build (tried multiple times, always get OOM'd in my VM), but this should fix it I believe:

https://github.com/niklaskorz/nixpkgs/commit/2d3d893b2be60cda72add128a23243c8fa22365d
