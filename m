From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: use node 24
Date: Thu, 05 Nov 2026 00:33:51 +0000
Message-ID: <582165.rc4475137205@nixpkgs.nixlore.dev>
In-Reply-To: <582165.patch.63b3f664cfd6@nixpkgs.nixlore.dev>
References: <582165@nixpkgs.nixlore.dev> <582165.patch.63b3f664cfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582165#discussion_r4475137205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -237,6 +259,10 @@ buildNpmPackage (finalAttrs: {
>      ; do
>        sed -i -E "s|it(\([\"']$test.*[\"'])|it.skip\1|" test/tests/*.js
>      done
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace app/build.sh \
> +      --replace-fail 'xargs -0 /usr/bin/codesign --force --sign -' 'xargs -0 -I {} true'

Is there a reason replacing this with `darwin.sigtool` (instead of `true`) doesn't work?
