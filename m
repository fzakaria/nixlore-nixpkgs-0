From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:37:49 +0000
Message-ID: <586342.rc4542446339@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542424199@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542424199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542446339
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -1,30 +1,40 @@
> [...]
>  
> -  nativeBuildInputs = [
> -    python3Packages.sip
> -    python3Packages.tomli
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    copyDesktopItems

This shouldnt be needed anymore following my other suggestion.
