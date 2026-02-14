From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clr-loader: 0.2.7.post0 -> 0.2.10
Date: Sat, 14 Feb 2026 15:13:43 +0000
Message-ID: <490215.rc2807574391@nixpkgs.nixlore.dev>
In-Reply-To: <490215.patch.26266250f626@nixpkgs.nixlore.dev>
References: <490215@nixpkgs.nixlore.dev> <490215.patch.26266250f626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490215#discussion_r2807574391
X-GitHub-Login: corngood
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

I think these should still be in buildInputs.  What problem were you trying to solve by moving them?

Edit: sorry, I see your note about this now.  I don't really understand why it would cause a problem unless they're propagated.  Is this not like a normal stdenv `buildInputs`?
