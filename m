From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: add distutils to build inputs
Date: Fri, 18 Jul 2025 06:45:52 +0000
Message-ID: <426287.rc2215139572@nixpkgs.nixlore.dev>
In-Reply-To: <426287.patch.567483364127@nixpkgs.nixlore.dev>
References: <426287@nixpkgs.nixlore.dev> <426287.patch.567483364127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426287#discussion_r2215139572
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
> @@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      nodejs
>      pkg-config
>      python3
> +    python3Packages.distutils

Why not use withPackages?
```suggestion
    (python3.withPackages (p: [p.distutils]))
```
This seems to be integrated with Python tighter
