From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Tue, 09 Dec 2025 10:45:56 +0000
Message-ID: <468179.rc2602096332@nixpkgs.nixlore.dev>
In-Reply-To: <468179.rc2596965469@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev> <468179.rc2596965469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#discussion_r2602096332
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "true";
> +  env.PUPPETEER_SKIP_DOWNLOAD = "true";
> +  env.TARGET = "${stdenv.targetPlatform.node.platform}-${stdenv.targetPlatform.node.arch}";
> +
> +  postConfigure = ''
> +    patchShebangs --build ./packages/cli/scripts
> +    npmBuildScript=build:bundle runHook npmBuildHook
> +  '';

So are we moving `buildPhase` to `configurePhase` with this?
