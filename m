From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 23:49:22 +0000
Message-ID: <479368.rc2688475776@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2687488113@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2687488113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2688475776
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      # audio
> +      pkgs.alsa-lib
> +      # input/display
> +      pkgs.udev
> +      pkgs.xorg.libX11
> +      pkgs.xorg.libXcursor
> +      pkgs.xorg.libXrandr
> +      pkgs.xorg.libXi

I'm not aware of related issues or this preference being documented, feel free to open one if you can't find it either. Personally I use `targetPkgs = _: [ \* ... */ ];` and import dependencies from the top, I'm not sure why this pattern was even introduced at `buildFHSEnv`.

Since there are already many references of `targetPkgs = pkgs: with pkgs;`, I didn't want to make extra "noise", but I'm glad I'm not the only one this pattern annoys :)
