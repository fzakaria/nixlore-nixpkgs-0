From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: rename to devin-desktop, bump to 3.3.18
Date: Fri, 26 Jun 2026 22:23:40 +0000
Message-ID: <535777.rc3484402192@nixpkgs.nixlore.dev>
In-Reply-To: <535777.rc3484398292@nixpkgs.nixlore.dev>
References: <535777@nixpkgs.nixlore.dev> <535777.rc3484398292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535777#discussion_r3484402192
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devin-desktop/package.nix b/pkgs/by-name/de/devin-desktop/package.nix
> @@ -35,23 +36,22 @@ buildVscode {
>    # Editing the `codium` binary (and shell scripts) within the app bundle causes the bundle's signature
>    # to be invalidated, which prevents launching starting with macOS Ventura, because VSCodium is notarized.
>    # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
> -  dontFixup = stdenv.hostPlatform.isDarwin;
> +  dontFixup = stdenvNoCC.hostPlatform.isDarwin;

hmmm yeah i consdiered this. i figured the buildVscode helper pulled it in. will fix
