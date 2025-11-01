From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 16:35:43 +0000
Message-ID: <455919.rc2483788932@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483788932
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -66,11 +76,23 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace libs/libsamplerate/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 3.1..3.18)' \
> +      'cmake_minimum_required(VERSION 4.0)'
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit rev-prefix;
> +  };

Hmm if you want this, maybe set `passthru.rev-prefix`, and use `finalAttrs.finalPackage.passthru.rev-prefix` in `src`. In that case, please add a separate commit that only changes the expression to use `finalAttrs` - before the commit that fixes the package.
