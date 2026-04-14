From: "DOCtorActoAntohich" <DOCtorActoAntohich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: `aarch64-darwin` support
Date: Tue, 14 Apr 2026 08:14:22 +0000
Message-ID: <509690.rc3078035649@nixpkgs.nixlore.dev>
In-Reply-To: <509690.rc3076058372@nixpkgs.nixlore.dev>
References: <509690@nixpkgs.nixlore.dev> <509690.rc3076058372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509690#discussion_r3078035649
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puddletag/package.nix b/pkgs/by-name/pu/puddletag/package.nix
> @@ -33,10 +33,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -  ];
> +  buildInputs =
> +    with qt;
> +    [
> +      qtbase
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      qtwayland

[0a2a148](https://github.com/NixOS/nixpkgs/pull/509690/commits/0a2a1488ead1108fbbd931bf59407459941a77da) here

briefly tested it on `x86_64-linux` (ubuntu) - at least it runs 🐳
