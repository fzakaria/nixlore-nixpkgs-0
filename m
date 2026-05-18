From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Mon, 18 May 2026 22:28:44 +0000
Message-ID: <521733.rc3262566473@nixpkgs.nixlore.dev>
In-Reply-To: <521733.patch.6389d2fadb59@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev> <521733.patch.6389d2fadb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#discussion_r3262566473
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    (lib.optional stdenv.hostPlatform.isDarwin makeBinaryWrapper)
>    ];

```suggestion
  nativeBuildInputs = [
    cmake
    pkg-config
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
```
