From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 23:11:03 +0000
Message-ID: <479368.rc2692392251@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2687660325@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2687660325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2692392251
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      [Desktop Entry]
> +      Name=Hytale Launcher
> +      Exec=hytale-launcher
> +      Type=Application
> +      Categories=Game;
> +      Terminal=false
> +      EOF
> +    '';

The `buildFHSEnv` builder is very limited compared to `stdenv.mkDerivation` or most others, it doesn't run the common build, install and other phases but only `extraInstallCommands`. So hooks like `copyDesktopItems` that change the install phases do nothing. It could be possible to call the hook in `extraInstallCommands`, but at that points a single `install` command is simpler.
