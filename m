From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glcontext: fix darwin build
Date: Tue, 03 Feb 2026 23:13:36 +0000
Message-ID: <478997.rc2761445817@nixpkgs.nixlore.dev>
In-Reply-To: <478997.patch.b3a614847cba@nixpkgs.nixlore.dev>
References: <478997@nixpkgs.nixlore.dev> <478997.patch.b3a614847cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478997#discussion_r2761445817
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glcontext/default.nix b/pkgs/development/python-modules/glcontext/default.nix
> @@ -26,7 +27,7 @@ buildPythonPackage rec {
>      libX11
>    ];
>  
> -  postPatch = ''
> +  postPatch = lib.optionalString (stdenv.isLinux) ''

```suggestion
  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux) ''
```
