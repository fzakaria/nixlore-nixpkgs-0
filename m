From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Thu, 25 Jun 2026 22:54:27 +0000
Message-ID: <535399.rc3478149786@nixpkgs.nixlore.dev>
In-Reply-To: <535399.rc3478127790@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.rc3478127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478149786
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -50,7 +45,8 @@ buildNpmPackage rec {
>  
>    postPatch = ''
>      # https://github.com/bitwarden/clients/pull/20480
> -    substituteInPlace package-lock.json apps/desktop/desktop_native/napi/package.json \
> +    # still related, however patching apps/desktop/desktop_native/napi/package.json causes failures now
> +    substituteInPlace package-lock.json \
>        --replace-fail '"@napi-rs/cli": "3.5.1"' '"@napi-rs/cli": "3.2.0"'

Without it, I get:
```
┃        > Validating consistency between /build/source/package-lock.json and /nix/store/rjydzjc6asd25wlqnpcamdkjbb1w5jj7-bitwarden-desktop-2026.6.0-npm-deps/package-lock.json
┃        > 255c255
┃        > <         "@napi-rs/cli": "3.5.1"
┃        > ---
┃        > >         "@napi-rs/cli": "3.2.0"
┃        >
```
