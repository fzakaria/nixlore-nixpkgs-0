From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: remove systemd's dependency on systemdMinimal
Date: Sat, 14 Nov 2026 18:23:05 +0000
Message-ID: <588294.rc4575071084@nixpkgs.nixlore.dev>
In-Reply-To: <588294.patch.e7ff91558555@nixpkgs.nixlore.dev>
References: <588294@nixpkgs.nixlore.dev> <588294.patch.e7ff91558555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588294#discussion_r4575071084
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
> @@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals enableSystemd [
>      "--cross-file=${writeText "crossfile.ini" ''
>        [binaries]
> -      systemctl = '${systemdMinimal}/bin/systemctl'
> +      systemctl = '/run/current-system/sw/bin/systemctl'

This file is used at build-time, this means that non-NixOS systems cannot build anymore dbus I believe.
