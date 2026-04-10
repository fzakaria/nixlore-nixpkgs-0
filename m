From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Fri, 10 Apr 2026 16:39:08 +0000
Message-ID: <505658.rc3065574149@nixpkgs.nixlore.dev>
In-Reply-To: <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3065574149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -20,19 +20,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
>  
>      # Source files
>      mkdir -p $out/share/zinit
> -    install -m0644 zinit{,-side,-install,-autoload}.zsh _zinit $out/share/zinit
> +    install -m0644 zinit{,-side,-install,-autoload,-additional}.zsh _zinit $out/share/zinit
>      install -m0755 share/git-process-output.zsh $out/share/zinit
> +    install -m0644 share/rpm2cpio.zsh $out/share/zinit

```suggestion
    install -m0444 zinit{,-side,-install,-autoload,-additional}.zsh _zinit $out/share/zinit
    install -m0555 share/git-process-output.zsh $out/share/zinit
    install -m0444 share/rpm2cpio.zsh $out/share/zinit
```
