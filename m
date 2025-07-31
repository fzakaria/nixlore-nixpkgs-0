From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib.systems, windows: Add Windows support to lib.systems and create Window team
Date: Thu, 31 Jul 2025 22:34:56 +0000
Message-ID: <429938.rc2246513529@nixpkgs.nixlore.dev>
In-Reply-To: <429938.patch.e044b4ac79da@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev> <429938.patch.e044b4ac79da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938#discussion_r2246513529
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8147,9 +8147,9 @@ with pkgs;
>      else if libc == "musl" then
>        musl
>      else if libc == "msvcrt" then
> -      windows.mingw_w64
> +      if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk
>      else if libc == "ucrt" then
> -      windows.mingw_w64
> +      if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk

I think we'll want to make this just the CRT dir at some point, but that can be TODO for later
