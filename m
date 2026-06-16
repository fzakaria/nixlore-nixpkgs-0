From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pod2mdoc: modernize
Date: Tue, 16 Jun 2026 00:13:20 +0000
Message-ID: <532131.rc3417323697@nixpkgs.nixlore.dev>
In-Reply-To: <532131.patch.5144ab1b8119@nixpkgs.nixlore.dev>
References: <532131@nixpkgs.nixlore.dev> <532131.patch.5144ab1b8119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532131#discussion_r3417323697
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pod2mdoc/package.nix b/pkgs/by-name/po/pod2mdoc/package.nix
> @@ -18,18 +19,23 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace Makefile --replace-fail "-DHAVE_OHASH=1" "-DHAVE_OHASH=0"
>    '';
>  
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
>    installPhase = ''

add `runHook {pre,post}Install` while we're at it?
