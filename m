From: "PandeCode" <PandeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.0.0
Date: Fri, 12 Jun 2026 15:01:08 +0000
Message-ID: <530500.rc3404277100@nixpkgs.nixlore.dev>
In-Reply-To: <530500.rc3401394364@nixpkgs.nixlore.dev>
References: <530500@nixpkgs.nixlore.dev> <530500.rc3401394364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530500#discussion_r3404277100
X-GitHub-Login: PandeCode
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

All done `pkg-config --libs --cflags wgpu-native` has the same output.
Thank you for this, i plan on eventually adding `.pc` files to other pkgs so I dont have to manually do it in my buildInputs everytime.
