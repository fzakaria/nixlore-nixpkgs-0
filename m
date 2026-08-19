From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] john: fix `7z2john` script
Date: Wed, 19 Aug 2026 22:35:46 +0000
Message-ID: <553511.rc3817213558@nixpkgs.nixlore.dev>
In-Reply-To: <553511.rc3817101902@nixpkgs.nixlore.dev>
References: <553511@nixpkgs.nixlore.dev> <553511.rc3817101902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553511#discussion_r3817213558
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
> @@ -133,6 +134,22 @@ stdenv.mkDerivation {
>      done
>    '';
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    export HOME="$TMPDIR"

Changed.
