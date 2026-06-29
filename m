From: "danilobuerger" <danilobuerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: support darwin
Date: Mon, 29 Jun 2026 09:35:57 +0000
Message-ID: <530303.rc3490685972@nixpkgs.nixlore.dev>
In-Reply-To: <530303.rc3490496165@nixpkgs.nixlore.dev>
References: <530303@nixpkgs.nixlore.dev> <530303.rc3490496165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530303#discussion_r3490685972
X-GitHub-Login: danilobuerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blink1-tool/package.nix b/pkgs/by-name/bl/blink1-tool/package.nix
> @@ -21,10 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      substituteInPlace Makefile \
>        --replace "@git submodule update --init" "true"
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''

Happy to change it but this was specifically targeting darwin to remove building a fat binary. Its gated on `ifeq "$(OS)" "macosx"` so linux arm64 wouldnt reach that. I think we should keep it in order to not build a fat binary though.
