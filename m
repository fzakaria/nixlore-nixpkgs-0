From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib.systems, windows: Add Windows support to lib.systems and create Window team
Date: Fri, 01 Aug 2025 15:24:12 +0000
Message-ID: <429938.rc2248256017@nixpkgs.nixlore.dev>
In-Reply-To: <429938.rc2246513529@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev> <429938.rc2246513529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938#discussion_r2248256017
X-GitHub-Login: RossSmyth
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

Yeah, I'll put a note in the tracking issue.
