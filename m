From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: use the same version of Node.js for everywhere
Date: Thu, 01 Jan 2026 15:25:34 +0000
Message-ID: <475880.rc2656430332@nixpkgs.nixlore.dev>
In-Reply-To: <475880.rc2656323291@nixpkgs.nixlore.dev>
References: <475880@nixpkgs.nixlore.dev> <475880.rc2656323291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475880#discussion_r2656430332
X-GitHub-Login: SemMulder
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

Agreed, it's rather confusing that you have to manually override `nodejs` for these hooks too :).
