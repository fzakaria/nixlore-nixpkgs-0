From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Sun, 11 Jan 2026 22:23:45 +0000
Message-ID: <477297.rc2680410015@nixpkgs.nixlore.dev>
In-Reply-To: <477297.rc2663617868@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev> <477297.rc2663617868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#discussion_r2680410015
X-GitHub-Login: dotlambda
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

> I also think `pygls_1` should just be pinned to always use `lsprotocol_2023` since it won't work without it.

That would violate the rule not to put versioned attributes in dependencies and lead to problems if some other package uses the unversioned pygls attribute. This is why overriding the package set is the only way to ensure only one version of every package is used.
Also note that pygls_1 is marked broken unless lsprotocol is overridden, which forces people to use the correct solution to this problem.
