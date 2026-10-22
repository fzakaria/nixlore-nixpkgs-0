From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 08:44:54 +0000
Message-ID: <577231.rc4346286700@nixpkgs.nixlore.dev>
In-Reply-To: <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4346286700
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -35,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      fpc
>      lazarus-qt6
> -    autoPatchelfHook
>      qt6Packages.wrapQtAppsHook
> -  ];
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;

This app wasn't build previously. It works now:

https://github.com/user-attachments/assets/ccfc1634-7ae4-4f90-a945-c31a31c1ad2d
