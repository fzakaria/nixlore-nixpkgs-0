From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Fri, 22 May 2026 05:29:24 +0000
Message-ID: <521756.rc3286028551@nixpkgs.nixlore.dev>
In-Reply-To: <521756.patch.62b227cea0f3@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.patch.62b227cea0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3286028551
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -45,29 +51,38 @@ rustPlatform.buildRustPackage {
> [...]
> +    desktopToDarwinBundle
>    ];
> 
>    buildInputs = [
> +    shaderc
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      alsa-lib

Just curious, don't you need to link some equivalent library on darwin? How does this work?
