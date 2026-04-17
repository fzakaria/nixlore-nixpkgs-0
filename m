From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Fri, 17 Apr 2026 10:17:22 +0000
Message-ID: <510555.rc3099482261@nixpkgs.nixlore.dev>
In-Reply-To: <510555.rc3099347887@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev> <510555.rc3099347887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#discussion_r3099482261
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

I believe the issue is caused by this upstream config: https://github.com/zed-industries/zed/blob/adfcb45abeceb797dff3b868efc8147f53c0068f/.cargo/config.toml#L19-L21

I have no idea why it wouldn't cause issues until my corrections PR. It might be the dependency cleanup removed some propagated dependencies that unintentionally made it work before. I'm currently compiling on aarch64-linux with that config removed to confirm.
