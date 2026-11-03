From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: add shell completions
Date: Tue, 03 Nov 2026 19:19:38 +0000
Message-ID: <582731.rc4459381602@nixpkgs.nixlore.dev>
In-Reply-To: <582731.patch.35467af52fe0@nixpkgs.nixlore.dev>
References: <582731@nixpkgs.nixlore.dev> <582731.patch.35467af52fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582731#discussion_r4459381602
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -41,6 +45,14 @@ buildGoModule (finalAttrs: {
>      mv $out/bin/control $out/bin/scion-control
>      mv $out/bin/daemon $out/bin/scion-daemon
>      set -e
> +  ''
> +  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Feels like we should have a hook in nixpkgs that does this, I'm surprised so many packages are doing this
