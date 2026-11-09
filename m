From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: fix runtime error
Date: Mon, 09 Nov 2026 19:58:54 +0000
Message-ID: <583005.rc4517320461@nixpkgs.nixlore.dev>
In-Reply-To: <583005.patch.1ebca8ecbbcb@nixpkgs.nixlore.dev>
References: <583005@nixpkgs.nixlore.dev> <583005.patch.1ebca8ecbbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583005#discussion_r4517320461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix
> @@ -19,28 +19,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -o git_version cc_local=${stdenv.cc}/bin/g++
> +    runHook postBuild
> +  '';

Please use makeTarget/makeFlags
