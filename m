From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayscale: add macOS application bundle
Date: Mon, 29 Jun 2026 15:58:22 +0000
Message-ID: <536595.rc3493031916@nixpkgs.nixlore.dev>
In-Reply-To: <536595.patch.e4f64d8fb514@nixpkgs.nixlore.dev>
References: <536595@nixpkgs.nixlore.dev> <536595.patch.e4f64d8fb514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536595#discussion_r3493031916
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trayscale/package.nix b/pkgs/by-name/tr/trayscale/package.nix
> @@ -47,6 +50,13 @@ buildGoModule (finalAttrs: {
>    postInstall = ''
>      sh ./dist.sh install $out
>      glib-compile-schemas $out/share/glib-2.0/schemas
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''

Try to use `desktopToDarwinBundle` instead.
