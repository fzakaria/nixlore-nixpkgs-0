From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add fuse3
Date: Mon, 10 Aug 2026 15:23:49 +0000
Message-ID: <545238.rc3750880813@nixpkgs.nixlore.dev>
In-Reply-To: <545238.patch.da0b8de1946c@nixpkgs.nixlore.dev>
References: <545238@nixpkgs.nixlore.dev> <545238.patch.da0b8de1946c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545238#discussion_r3750880813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -60,6 +67,10 @@ buildGoModule (finalAttrs: {
>          ]
>        }"
>    ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapProgram $out/bin/restic \
> +      --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
> +  ''
>    + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''

This should use canExecute
