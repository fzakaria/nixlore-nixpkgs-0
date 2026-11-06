From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: use node 24
Date: Fri, 06 Nov 2026 17:06:34 +0000
Message-ID: <582165.rc4495327289@nixpkgs.nixlore.dev>
In-Reply-To: <582165.rc4475137205@nixpkgs.nixlore.dev>
References: <582165@nixpkgs.nixlore.dev> <582165.rc4475137205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582165#discussion_r4495327289
X-GitHub-Login: skowalak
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

I tried that and I got a `SigTool::NotAMachOFileException` so I did not try it further. The signing loop on line 308 ff. does not get this because it checks `isMachO` on each file first. I found a similar loop in the Swift compiler package and just stole that. I am thankful for hints if this is not a good solution.
