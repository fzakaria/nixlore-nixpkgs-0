From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Mon, 30 Nov 2026 15:24:05 +0000
Message-ID: <595488.rc4741299123@nixpkgs.nixlore.dev>
In-Reply-To: <595488.patch.f526f941c714@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.patch.f526f941c714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4741299123
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
> @@ -95,15 +91,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postInstall = lib.optionalString graphicsSupport ''
>      ln -s $out/libexec/w3m/w3mimgdisplay $out/bin
>    '';
>  
>    hardeningDisable = [ "format" ];
>  
>    configureFlags = [
> +    "--sysconfdir=/etc"

I’m assuming it’s better to allow this than inject the config into the build’s closure?
