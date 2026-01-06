From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 06 Jan 2026 05:06:12 +0000
Message-ID: <477297.rc2663617868@nixpkgs.nixlore.dev>
In-Reply-To: <477297.patch.22e7553d66ff@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev> <477297.patch.22e7553d66ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#discussion_r2663617868
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-language-server/package.nix b/pkgs/by-name/cm/cmake-language-server/package.nix
> @@ -11,7 +11,15 @@
>    versionCheckHook,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  pythonPackages = python3Packages.overrideScope (

For something like `lsprotocol_2023` -> `lsprotocol_2025` which is known to be a breaking update. I don't think it makes sense to use `overrideScope` here to override to `lsprotocol_2023` & `pygls_1`. It makes it very easy to accidentally mix incompatible versions of dependencies (which would've previously been caught by `pythonCatchConflictsHook`).

I also think `pygls_1` should just be pinned to always use `lsprotocol_2023` since it won't work without it.
