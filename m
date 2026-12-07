From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvsneslib: 4.2.0 -> 4.8.0
Date: Mon, 07 Dec 2026 13:49:26 +0000
Message-ID: <596844.rc4826256114@nixpkgs.nixlore.dev>
In-Reply-To: <596844.rc4816892971@nixpkgs.nixlore.dev>
References: <596844@nixpkgs.nixlore.dev> <596844.rc4816892971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596844#discussion_r4826256114
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -3,79 +3,71 @@
> [...]
>  
> +  # Same files as upstream's release target
>    installPhase = ''
>      runHook preInstall
> -    cp -r . $out
> +
> +    mkdir -p $out/pvsneslib
> +    cp -r devkitsnes snes-examples vscode-template $out

upstream's default `make all` already builds the examples, so I added an installCheck that builds `hello_world` against the installed package so it checks that the package works as an SDK
