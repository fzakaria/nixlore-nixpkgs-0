From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sun, 12 Apr 2026 03:19:36 +0000
Message-ID: <504934.rc3068902218@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068902218
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    npmFlags = [ "--loglevel=verbose" ];
> +    dontNpmBuild = true;
> +    postInstall = ''
> +      # it would be neater if this were a 'ln -s', but this is not possible
> +      # because common/sources/notificationService.js has a circular dependency
> +      # back on DocService
> +      cp -r ${common}/lib/node_modules/common $out/lib/node_modules/Common
> +      ln -s $out/lib/node_modules/coauthoring $out/lib/node_modules/DocService

Opened https://github.com/Euro-Office/server/pull/17 which should resolve this issue and allow for proper symlinking
