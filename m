From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Mon, 30 Nov 2026 16:51:48 +0000
Message-ID: <595488.rc4742482490@nixpkgs.nixlore.dev>
In-Reply-To: <595488.rc4741299123@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.rc4741299123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4742482490
X-GitHub-Login: anthonyroussel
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

Yes, for a CLI program, a system-wide `/etc` configuration file makes sense in nixpkgs. Injecting the config into the closure would mean rebuilding w3m on every settings change. Debian, Fedora and Gentoo use `/etc` too.
