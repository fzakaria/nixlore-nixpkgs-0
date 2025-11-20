From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 11:31:35 +0000
Message-ID: <463349.rc2545635361@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2545331874@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2545331874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2545635361
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -194,12 +194,15 @@ stdenv.mkDerivation (finalAttrs: {
>        -o -name '*.target.mk' \
>      \) -exec rm -r {} +
>  
> -    mkdir -p "$packageOut/build"
> +    mkdir -p "$packageOut/build/corePlugin"
> +    cp plugins/manifest.json "$packageOut/build/corePlugin"

Hmm interesting. It seems to have that, but `pnpm-lock.yaml` was also updated in that PR https://github.com/immich-app/immich/pull/23621/files#diff-32824c984905bb02bc7ffcef96a77addd1f1602cff71a11fbbfdd7f53ee026bb
https://github.com/immich-app/immich/blob/edbdc14178b244e75d0c01c2d808b407d5547541/pnpm-lock.yaml#L308-L318

Perhaps we can just using pnpm and ignore `package-lock.json`? I'll ask upstream

EDIT: asked here https://github.com/immich-app/immich/pull/23621#issuecomment-3557520176
