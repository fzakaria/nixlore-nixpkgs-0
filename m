From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: use the same version of Node.js for everywhere
Date: Thu, 01 Jan 2026 12:24:41 +0000
Message-ID: <475880.rc2656323291@nixpkgs.nixlore.dev>
In-Reply-To: <475880.patch.4e362566c87c@nixpkgs.nixlore.dev>
References: <475880@nixpkgs.nixlore.dev> <475880.patch.4e362566c87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475880#discussion_r2656323291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -40,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      yarn-berry
> -    nodejs_22
> -    yarn-berry.yarnBerryConfigHook
> +    nodejs
> +    (yarn-berry.yarnBerryConfigHook.override { inherit nodejs; })

@flokl @Artturin @yuyuyureka This override should probably happen by default, i.e., `yarn-berry.yarnBerryConfigHook` should use `yarn-berry.nodejs`.
