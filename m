From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 16:57:24 +0000
Message-ID: <503470.rc2996365371@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2991524405@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2991524405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2996365371
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +    extraPostPatch = ''
> +      export BASEBROWSER_VERSION=$(cat ${src}/browser/config/version.txt)
> +    '';
> +
> +    extraConfigureFlags = [
> +      # our adaptations for nixpkgs
> +      "--with-base-browser-version=$BASEBROWSER_VERSION"

Not sure how I got this wrong. Thanks, I change it! (this also probably fixes the "about" screen version number)
