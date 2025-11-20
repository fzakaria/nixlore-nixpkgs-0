From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.zeroc-ice: mark as broken
Date: Thu, 20 Nov 2025 00:54:34 +0000
Message-ID: <462470.rc2543990679@nixpkgs.nixlore.dev>
In-Reply-To: <462470.patch.67b2a831d0f5@nixpkgs.nixlore.dev>
References: <462470@nixpkgs.nixlore.dev> <462470.patch.67b2a831d0f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462470#discussion_r2543990679
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeroc-ice/default.nix b/pkgs/development/python-modules/zeroc-ice/default.nix
> @@ -27,11 +28,16 @@ buildPythonPackage rec {
> [...]
>      description = "Comprehensive RPC framework with support for Python, C++, .NET, Java, JavaScript and more";
>      mainProgram = "slice2py";
>      maintainers = [ ];
> +
> +    # Upstream PR: https://github.com/zeroc-ice/ice/pull/2910
> +    # But this hasn't been merged into the 3.7 branch, and the patch doesn't
> +    # apply cleanly.
> +    broken = pythonAtLeast "3.13";

Why don't you use `disabled` instead? That's normal for python packages
