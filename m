From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix build/host platform cross-compilation
Date: Tue, 13 Jan 2026 12:20:25 +0000
Message-ID: <479317.rc2686175979@nixpkgs.nixlore.dev>
In-Reply-To: <479317.rc2684884989@nixpkgs.nixlore.dev>
References: <479317@nixpkgs.nixlore.dev> <479317.rc2684884989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479317#discussion_r2686175979
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

> `nix.settings.system-features = [ "gccarch-x86-64" "gccarch-znver2" ];`

You should not write this, this is what your system can run, not what your system can build. But it should not interfere with eval results.

> The meson hook will fail with error if only setting system to the “x86_64-linux” for the buildPlatform with:

Yes, this is caused by a wrong condition. Fixing in #479638

> If the buildPlatform has not been specified at all, then the nix will use hostPlatform as a build one (not the current system) resulting in illegal instructions.

This is intended.
