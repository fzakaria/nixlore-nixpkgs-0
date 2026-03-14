From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscreen: 1.1.2 -> 1.2.0
Date: Sat, 14 Mar 2026 02:29:20 +0000
Message-ID: <499501.rc2934527624@nixpkgs.nixlore.dev>
In-Reply-To: <499501.patch.e53897443ea9@nixpkgs.nixlore.dev>
References: <499501@nixpkgs.nixlore.dev> <499501.patch.e53897443ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499501#discussion_r2934527624
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -53,19 +47,22 @@ buildNpmPackage (finalAttrs: {
> [...]
> -      # https://github.com/electron-userland/electron-builder/blob/fa6fc16/docs/code-signing.md#how-to-disable-code-signing-during-the-build-process-on-macos
> -      export CSC_IDENTITY_AUTO_DISCOVERY=false
> +      # https://www.electron.build/code-signing-mac.html#how-to-disable-code-signing-during-the-build-process-on-macos
> +      npm exec electron-builder -- \
> +        --dir \
> +        -c.electronDist=electron-dist \
> +        -c.electronVersion=${electron.version} \
> +        -c.mac.identity=null

We can merge these two and use lib.optionalString to only add the flag for darwin?
