From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: 3.0.47 -> 3.0.53
Date: Sun, 13 Sep 2026 13:06:43 +0000
Message-ID: <562174.rc3999700334@nixpkgs.nixlore.dev>
In-Reply-To: <562174.patch.247f916473cd@nixpkgs.nixlore.dev>
References: <562174@nixpkgs.nixlore.dev> <562174.patch.247f916473cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562174#discussion_r3999700334
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -7,16 +7,20 @@
> [...]
>  let
>    packageName = "filen-desktop";
> -  packageVersion = "3.0.47";
> +  packageVersion = "3.0.53";
>    desktopName = "Filen Desktop";
>    appName = "Filen";
> +  rcloneArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
> +  rcloneOs = if stdenv.hostPlatform.isDarwin then "osx" else "linux";

meta.platforms permit more than just {x86_64,aarch64}-{linux,darwin}
