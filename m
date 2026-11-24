From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Tue, 24 Nov 2026 21:44:34 +0000
Message-ID: <543550.rc4686969098@nixpkgs.nixlore.dev>
In-Reply-To: <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r4686969098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -39,6 +43,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      pythonPackages.cachetools
>      pythonPackages.pykka
>      pythonPackages.requests
> +    # Provides pkg_resources; remove when upstream replaces it.
> +    pythonPackages.setuptools_80

Versioned attributes are not allowed in Python package `dependencies`. Use `overrideScope` or pkg-resources-backport.
