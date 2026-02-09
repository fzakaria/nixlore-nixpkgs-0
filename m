From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 10:52:34 +0000
Message-ID: <488508.rc2781952519@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780666005@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780666005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2781952519
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -242,7 +242,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0003-Fix-NixOS-containers.patch
>      ./0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
>      ./0009-add-rootprefix-to-lookup-dir-paths.patch
> -    ./0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch

Upstream doesn't care about this feature when I asked them. It's completely undiscoverable for a user right now. The only way a user would know where to store these sleep scripts, is if they read our patches.

((Btw. I agree with your real real position.))

However, I found a single user in Nixpkgs (`fw-fanctrl`) that actually exercises this undocumented feature, so I'll add the same workaround as for system-shutdown.
