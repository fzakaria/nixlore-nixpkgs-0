From: "jonasgloning" <jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: add shell completions
Date: Thu, 05 Nov 2026 07:48:06 +0000
Message-ID: <582731.rc4477851021@nixpkgs.nixlore.dev>
In-Reply-To: <582731.rc4459391471@nixpkgs.nixlore.dev>
References: <582731@nixpkgs.nixlore.dev> <582731.rc4459391471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582731#discussion_r4477851021
X-GitHub-Login: jonasgloning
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
> +    for cmd in scion scion-pki; do

They do, but scion and scion-pki are the only clis intended to be used interactively, aren't they? I've only ever used the others as systemd services.
But of course I can also add the remaining.
