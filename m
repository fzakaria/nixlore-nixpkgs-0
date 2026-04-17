From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Fri, 17 Apr 2026 09:55:06 +0000
Message-ID: <510555.rc3099347887@nixpkgs.nixlore.dev>
In-Reply-To: <510555.patch.d5aa00c05dd9@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev> <510555.patch.d5aa00c05dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#discussion_r3099347887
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

I'm fine with going with a workaround like this for now, but I do wonder what's causing linker issues on just aarch64-linux here, as x86_64-linux appears to be completely fine 🤔
