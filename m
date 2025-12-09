From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Tue, 09 Dec 2025 15:07:26 +0000
Message-ID: <468179.rc2603066972@nixpkgs.nixlore.dev>
In-Reply-To: <468179.rc2596965469@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev> <468179.rc2596965469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#discussion_r2603066972
X-GitHub-Login: yajo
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

As you can see a few lines above, I've already overridden the `npmBuildScript` to be `build:binary`. However, that task fails if `build:bundle` task is not done beforehand.

Since `npmBuildHook` already does some work for us, I wanted to reuse it. However, I can't reuse it in `buildPhase` because of https://github.com/NixOS/nixpkgs/pull/468179/files#r2602018029.

I guess it's not the most exemplary way to do it... If you have some suggestion, I'm open.
