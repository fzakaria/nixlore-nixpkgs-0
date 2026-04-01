From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Wed, 01 Apr 2026 10:19:29 +0000
Message-ID: <505658.rc3021156287@nixpkgs.nixlore.dev>
In-Reply-To: <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3021156287
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -20,27 +20,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
>  
>      # Source files
>      mkdir -p $out/share/zinit
> -    install -m0644 zinit{,-side,-install,-autoload}.zsh _zinit $out/share/zinit
> +    install -m0644 zinit{,-side,-install,-autoload,-additional}.zsh _zinit $out/share/zinit
>      install -m0755 share/git-process-output.zsh $out/share/zinit
> +    install -m0644 share/rpm2cpio.zsh $out/share/zinit

The only way the `.rpm` extraction path can work at all for `darwin` installation. Linux unaffected.
