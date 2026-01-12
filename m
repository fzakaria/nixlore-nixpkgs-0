From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: fix build with gcc15 and add darwin support
Date: Mon, 12 Jan 2026 11:34:32 +0000
Message-ID: <479303.rc2681904537@nixpkgs.nixlore.dev>
In-Reply-To: <479303.patch.c26fd684d13e@nixpkgs.nixlore.dev>
References: <479303@nixpkgs.nixlore.dev> <479303.patch.c26fd684d13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479303#discussion_r2681904537
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -76,14 +80,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # GTK4 is not supported yet. See:
>    # https://github.com/eclipse-platform/eclipse.platform.swt/issues/652
> -  makeFlags = "gtk3";
> -  preBuild = ''
> +  makeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "gtk3" ];
> +
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-std=gnu17";
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux "substituteInPlace library/make_linux.mak --replace-fail 'CFLAGS += -Werror' ''";

This is the core change. It would have been a bit more ideal if these were separated from the rest of the linux / darwin splitting changes, but this is a bit too much to ask I guess.
