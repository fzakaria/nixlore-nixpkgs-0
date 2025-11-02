From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: fix desktop entry, so other programs can open jetbrains-toolbox
Date: Sun, 02 Nov 2025 18:48:06 +0000
Message-ID: <453271.rc2484952176@nixpkgs.nixlore.dev>
In-Reply-To: <453271.patch.61eed7478f71@nixpkgs.nixlore.dev>
References: <453271@nixpkgs.nixlore.dev> <453271.patch.61eed7478f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453271#discussion_r2484952176
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
> @@ -93,7 +104,7 @@ selectKernel {
>        runScript = "${src}/bin/jetbrains-toolbox --update-failed";
>  
>        extraInstallCommands = ''
> -        install -Dm0644 ${src}/bin/jetbrains-toolbox.desktop -t $out/share/applications
> +        install -Dm0644 ${desktopItem}/share/applications/jetbrains-toolbox.desktop -t $out/share/applications

You can also use `copyDesktopItems`
