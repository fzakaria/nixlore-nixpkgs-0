From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 03:48:33 +0000
Message-ID: <441029.rc2331934274@nixpkgs.nixlore.dev>
In-Reply-To: <441029.rc2331836539@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.rc2331836539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2331934274
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    pyradios_1-0-2
> +    zenlog
> +    requests-cache
> +    rich
> +    pick
> +  ];
> +
> +  propagatedBuildInputs = [

This change, when propagated, seems to break tests for the `nix-community/home-manager` PR I drafted;

```
       error: attribute 'dependencies' missing
       at /nix/store/5kw9s83f8xy4mb73dkid4bglz0a0wwii-source/modules/programs/radio-active.nix:383:47:
          382|               finalAttrs: previousAttrs: {
          383|                 dependencies = (withoutFfmpeg previousAttrs.dependencies) ++ [
             |                                               ^
          384|                   pkgs.vlc
```
