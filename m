From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: `aarch64-darwin` support
Date: Tue, 14 Apr 2026 18:26:10 +0000
Message-ID: <509690.rc3081581661@nixpkgs.nixlore.dev>
In-Reply-To: <509690.rc3076058372@nixpkgs.nixlore.dev>
References: <509690@nixpkgs.nixlore.dev> <509690.rc3076058372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509690#discussion_r3081581661
X-GitHub-Login: NickCao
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

Oh wait, didn't notice this one is still on qt5, which my comment does not apply, does this build on qt6?
