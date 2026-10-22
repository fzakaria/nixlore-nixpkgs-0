From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:17:35 +0000
Message-ID: <577194.rc4345545840@nixpkgs.nixlore.dev>
In-Reply-To: <577194@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345545840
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

https://github.com/user-attachments/assets/64ea9c50-2b37-49b3-84d3-b10320983b5d
