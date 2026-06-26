From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: rename to devin-desktop, bump to 3.3.18
Date: Fri, 26 Jun 2026 22:22:16 +0000
Message-ID: <535777.rc3484398292@nixpkgs.nixlore.dev>
In-Reply-To: <535777.patch.f727724f2c81@nixpkgs.nixlore.dev>
References: <535777@nixpkgs.nixlore.dev> <535777.patch.f727724f2c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535777#discussion_r3484398292
X-GitHub-Login: sarahec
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

`stdenvNoCC` vs. `stdenv` is based on the assumption that it's being pulled into the build closure. This turns out not to be true (ask dotlambda if you need confirmation).
