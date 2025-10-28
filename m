From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 2.7.4 -> 2.9.3
Date: Tue, 28 Oct 2025 07:33:14 +0000
Message-ID: <443407.rc2468234973@nixpkgs.nixlore.dev>
In-Reply-To: <443407.rc2352262565@nixpkgs.nixlore.dev>
References: <443407@nixpkgs.nixlore.dev> <443407.rc2352262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443407#discussion_r2468234973
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
> @@ -59,7 +59,9 @@ rustPlatform.buildRustPackage {
>      substituteInPlace justfile \
>          --replace-fail "version := \`git describe\`" "version := \"${version}\"" \
>          --replace-fail "DESTPREFIX := '/app'" "DESTPREFIX := '$out'" \
> +        --replace-fail "APPID := 'de.swsnr.turnon.Devel'" "APPID := 'de.swsnr.turnon'" \
>          --replace-fail "just --list" "just compile" # Replacing the default recipe with the compile command as just-hook-buildPhase runs the default recipe to compile the package.
> +    substituteInPlace de.swsnr.turnon.desktop --replace-fail "DBusActivatable=true" "DBusActivatable=false"

Given that it doesn't have a module, it makes the .desktop file unusable if you forget to add that service.
Is it necessary to have dbus support?
