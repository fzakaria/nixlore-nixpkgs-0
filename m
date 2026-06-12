From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.0.0
Date: Fri, 12 Jun 2026 07:09:57 +0000
Message-ID: <530500.rc3401394364@nixpkgs.nixlore.dev>
In-Reply-To: <530500.patch.9cf5ce4afebc@nixpkgs.nixlore.dev>
References: <530500@nixpkgs.nixlore.dev> <530500.patch.9cf5ce4afebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530500#discussion_r3401394364
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
> @@ -35,6 +35,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
>      vulkan-loader
> +
> +    (makePkgconfigItem (

Judging from other packages, I don't think this is meant to go into `buildInputs`. Have a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/boost/generic.nix or https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sy/symfpu/package.nix for example. Also note the use of `copyPkgconfigItems` and `env.includedir` in these examples.
