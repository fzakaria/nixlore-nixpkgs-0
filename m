From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 2.7.4 -> 2.9.3
Date: Tue, 16 Sep 2025 12:08:40 +0000
Message-ID: <443407.rc2352262565@nixpkgs.nixlore.dev>
In-Reply-To: <443407.patch.c4184c3a521b@nixpkgs.nixlore.dev>
References: <443407@nixpkgs.nixlore.dev> <443407.patch.c4184c3a521b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443407#discussion_r2352262565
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

It fails to launch on kde with `dbusActivable=true`. The dbus service file is present in the build output but it doesn't get loaded. If anyone knows how to solve that let me know.
 
 `DBusActivatable=false` works for me but I don't know if this the correct way to do it.
