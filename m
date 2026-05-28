From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Thu, 28 May 2026 18:11:07 +0000
Message-ID: <493004.rc3319810937@nixpkgs.nixlore.dev>
In-Reply-To: <493004.rc3319748321@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev> <493004.rc3319748321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#discussion_r3319810937
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -82,6 +84,9 @@ assert
>      ]) > 1
>    );
>  
> +let
> +  isCross = !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform;

But that would incorrectly use x86_64 inputs in a i686 output.
