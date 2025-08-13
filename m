From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs: fix mail notifications
Date: Wed, 13 Aug 2025 20:04:13 +0000
Message-ID: <432753.rc2274507190@nixpkgs.nixlore.dev>
In-Reply-To: <432753.r3117506804@nixpkgs.nixlore.dev>
References: <432753@nixpkgs.nixlore.dev> <432753.r3117506804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432753#discussion_r2274507190
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mj/mjml-cli/package.nix b/pkgs/by-name/mj/mjml-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    #yarnBuildHook
> +    nodejs
> +  ];
> +
> +  buildPhase = ''
> +    yarn workspace mjml-cli build

You can use the `yarnBuildScript` and `yarnBuildFlags` with `yarnBuildHook` to avoid to write a `buildPhase`. (you can see https://github.com/NixOS/nixpkgs/blob/df15cfaf62e8f00d6ae99c475977324c7cada722/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix#L41 and what the hook script is doing [here](https://github.com/NixOS/nixpkgs/blob/30d2304c54958bdb625ebb3aaeb24e274911a176/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh#L16))

If you don't want to use those, please add a `runHook preBuild` and `runHook postBuild` before and after the build phase and delete the commented line with `yarnBuildHook`.
