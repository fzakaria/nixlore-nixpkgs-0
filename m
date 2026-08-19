From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 13:04:18 +0000
Message-ID: <553241.rc3813194674@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805683602@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805683602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3813194674
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -69,87 +82,70 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Needs to be install check for macos, inbuilt tests fail unless they are installed first
>    doCheck = false;
> -
> -  doInstallCheck = true;
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>    installCheckPhase = ''
> -    runHook preInstallCheck
> +    runHook preCheck

I honestly just changed it to checkPhase and then back, and forgot to check the names of the hooks it calls. Thanks for picking this up!
