From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 05:25:23 +0000
Message-ID: <488508.rc2780666005@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780666005
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -242,7 +242,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0003-Fix-NixOS-containers.patch
>      ./0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
>      ./0009-add-rootprefix-to-lookup-dir-paths.patch
> -    ./0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch

> This feature is not exposed in our module system and discouraged by upstream: https://www.freedesktop.org/software/systemd/man/latest/systemd-sleep.html#

I'm not sure I can agree that saying it's "intended for local use only and should be considered hacks" means that we shouldn't support it. As with `SYSTEMD_BINARY_PATH` and `systemd/system-shutdown` scripts, this is a legitimate and intended feature of systemd that cannot work without modification due to the way NixOS works. The point being made in that documentation is that an actual application that can actually be bothered to take the time to bind to dbus APIs and react to events consciously should do so; a user who just wants a thing to happen on sleep is not that.

(Of course as with anything that we patch, my real position is that we should work with upstream on an upstreamable solution that we can use)

((Of course my *real* real position is that NixOS should be managing `/usr/lib/systemd` rather than `/etc/systemd`, in which case we could just manager `/usr/lib/systemd/system-sleep`))
