From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 22:15:20 +0000
Message-ID: <479368.rc2688299191@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2687488113@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2687488113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2688299191
X-GitHub-Login: eveeifyeve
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

Is there an issue open about referencing it from the top like this for `buildFHSEnv`:
```nix
{
libx11,
libxcursor,
libxrandr
libxi,
...
}:
...
```

Because it's really weird why you reference pkgs when you can parse it in at the top.
