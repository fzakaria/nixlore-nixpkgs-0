From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcat-openbsd: 1.219-1 -> 1.234-1; fix build with gcc15; modernize
Date: Sat, 03 Jan 2026 04:33:15 +0000
Message-ID: <476197.rc2658710359@nixpkgs.nixlore.dev>
In-Reply-To: <476197.rc2658702416@nixpkgs.nixlore.dev>
References: <476197@nixpkgs.nixlore.dev> <476197.rc2658702416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476197#discussion_r2658710359
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcat-openbsd/package.nix b/pkgs/by-name/ne/netcat-openbsd/package.nix
> @@ -35,14 +35,13 @@ stdenv.mkDerivation rec {
> [...]
> +    install -Dm755 -t $out/bin nc
>      installManPage nc.1
>  
>      runHook postInstall
>    '';
>  
> -  doInstallCheck = true;
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Done
