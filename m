From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dbus: fix
Date: Tue, 24 Feb 2026 20:08:28 +0000
Message-ID: <493766.rc2849306258@nixpkgs.nixlore.dev>
In-Reply-To: <493766.patch.ac2efbaebff4@nixpkgs.nixlore.dev>
References: <493766@nixpkgs.nixlore.dev> <493766.patch.ac2efbaebff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493766#discussion_r2849306258
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
> @@ -95,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isStatic {
> +    NIX_LDFLAGS = "-lcap-ng";
> +  };

Someone yell at me if we'd rather eat the rebuild and do `env.NIX_LDFLAGS = lib.optionalString ...`.
