From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Thu, 30 Oct 2025 22:40:07 +0000
Message-ID: <456065.rc2479690196@nixpkgs.nixlore.dev>
In-Reply-To: <456065.patch.fbf01f54b175@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev> <456065.patch.fbf01f54b175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#discussion_r2479690196
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1867,963 +1094,524 @@ mapAliases {
> [...]
> -  util-linuxCurses = util-linux; # Added 2022-04-12
> -  utillinux = util-linux; # Added 2020-11-24, keep until node2nix is phased out, see https://github.com/NixOS/nixpkgs/issues/229475
> -  v8 = throw "`v8` has been removed as it's unmaintained for several years and has vulnerabilites. Please migrate to `nodejs.libv8`"; # Added 2024-12-21
> -  vaapiIntel = intel-vaapi-driver; # Added 2023-05-31
> -  vaapiVdpau = libva-vdpau-driver; # Added 2024-06-05
> -  validphys2 = throw "validphys2 has been removed, since it has a broken dependency that was removed"; # Added 2024-08-21
> +  util-linuxCurses = throw "'util-linuxCurses' has been renamed to/replaced by 'util-linux'"; # Converted to throw 2025-10-27
> +  utillinux = throw "'utillinux' has been renamed to/replaced by 'util-linux'"; # Converted to throw 2025-10-27

The commit message on cede056a56d5c0a9c0bb691c397a80f9a9768773 asserts that “This was fixed upstream in `node2nix` in 2020”, but it’s wrong: `node2nix` incorrectly prefers `utillinux` over `util-linux`, and therefore hits this `throw`.

- svanderburg/node2nix#336
