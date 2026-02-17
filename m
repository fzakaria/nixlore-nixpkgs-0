From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Tue, 17 Feb 2026 19:48:50 +0000
Message-ID: <438033.rc2818779741@nixpkgs.nixlore.dev>
In-Reply-To: <438033.patch.c065744b6558@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.patch.c065744b6558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2818779741
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -200,6 +217,30 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      rm -r node_modules/@signalapp/sqlcipher
>      cp -r ${signal-sqlcipher} node_modules/@signalapp/sqlcipher
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # fs-xattr is required at runtime by preload.wrapper.js,

I like the idea of building fs-xattr explicitly also on linux. Maybe we could pass `-c.npmRebuild=false` unconditionally to reduce the number of platform specific code?
