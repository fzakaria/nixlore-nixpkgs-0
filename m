From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Mon, 17 Aug 2026 13:17:49 +0000
Message-ID: <553241.rc3796683834@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3796264641@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3796264641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3796683834
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -69,87 +80,64 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  # Tests must run after install.
> +  # Needs to be install check for macos, inbuilt tests fail unless they are installed first
>    doCheck = false;
> -
> -  doInstallCheck = true;
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>    installCheckPhase = ''

It is part of it. Currently, it doesn't even on Darwin. There is some series of changes I'm making that break the tests. Need to basically bisect to see what is properly breaking on macOS with the reformat
