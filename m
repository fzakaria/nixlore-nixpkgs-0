From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clr-loader: 0.2.7.post0 -> 0.2.10
Date: Sun, 15 Feb 2026 02:57:58 +0000
Message-ID: <490215.rc2808383311@nixpkgs.nixlore.dev>
In-Reply-To: <490215.rc2807574391@nixpkgs.nixlore.dev>
References: <490215@nixpkgs.nixlore.dev> <490215.rc2807574391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490215#discussion_r2808383311
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
> @@ -49,20 +51,20 @@ buildPythonPackage {
> [...]
>    nativeBuildInputs = [
>      setuptools
>      setuptools-scm
>      wheel
>      dotnetCorePackages.sdk_8_0
> -  ];
> +  ]
> +  ++ dotnetCorePackages.sdk_8_0.packages;

I am fixing this package as a prerequisite to fixing `pythonnet`. I couldn't get pythonnet to build with `dotnetCorePackages.sdk_8_0.packages` in `buildInputs`, but I could with this change.

I am not sure if this was the right fix, so how about I move this back to `buildInputs` for now, and tackle it when I have time to fix pythonnet?
