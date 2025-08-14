From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui: install desktop entry in postInstall
Date: Thu, 14 Aug 2025 15:53:33 +0000
Message-ID: <433700.rc2277031798@nixpkgs.nixlore.dev>
In-Reply-To: <433700.patch.04c558495a0e@nixpkgs.nixlore.dev>
References: <433700@nixpkgs.nixlore.dev> <433700.patch.04c558495a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433700#discussion_r2277031798
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
> @@ -43,6 +43,10 @@ rustPlatform.buildRustPackage rec {
>    '';
>    doInstallCheck = true;
>  
> +  postInstall = ''
> +    install -Dm644 src/extra/jellyfin-tui.desktop $out/share/applications/jellyfin-tui.desktop
> +  '';
> +

```suggestion
  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
    install -Dm644 src/extra/jellyfin-tui.desktop $out/share/applications/jellyfin-tui.desktop
  '';

```
