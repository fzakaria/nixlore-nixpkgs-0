From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Sun, 27 Jul 2025 14:15:50 +0000
Message-ID: <425950.c3124446884@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3124446884
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So to say it's still packaged in other repos is misleading.

According to the Steam hardware survey for June 2025:

* "SteamOS Holo" 64 bit - 31.04%
  * The most common Linux distro for steam gamers
    * Beats out the next actual distro by 12.47%
    * Beats out entirety of "Other" by 10.17%
  * Flatpak focused, can use AUR but uncommon
* "Arch Linux" 64 bit - 10.49%
  * AUR or Flatpak
* Freedesktop SDK 24.08 (Flatpak runtime) 64 bit - 6.62%
  * Literally from flatpak
* "CachyOS" 64 bit - 3.18%
  * AUR or Flatpak
* "EndeavourOS Linux" 64 bit - 2.40%
  * AUR or Flatpak
* "Manjaro Linux" 64 bit - 2.46%
  * AUR or Flatpak
* "Bazzite 42 (FROM Fedora Kinoite)" 64 bit - 2.37%
  * Primarily Flatpak

|Type|Percent|
|-|-|
|Access to AUR (actual)|49.57%|
|Access to AUR (minus SteamOS)|18.54%|
|Primarily Flatpak|33.41%|
|Access to Flatpak|~100%(?)|

From this we can derive that Flathub and the AUR alone as repositories likely reflects a significant portion of "Linux Gamers".

As with any survey this is just a sample but the numbers hold pretty strong across each month.

https://www.gamingonlinux.com/steam-tracker/

Additionally Flatpak is cross-distro package-manager like nix and flathub being a repository with it's package source on GitHub like nixpkgs.

(This also ignores case of the popular emudeck, which fetches the pre-compiled ryubing directly from the Ryubing releases. I bring this up last as it's not a "repository" but it's a common method people use to fetch the emulator. Most importantly the source is hosted on GitHub.)

---

> Comparing this with Dolphin Emulator is a night and day difference

I understand Dolphin is part of the discussion but, Dolphin is a 21 year old emulator for the GameCube, released 23 years ago and the Wii released 18 years ago.

More apt comparisons for repo coverage would be looking at modern emulators (which companies try to protect more actively):
("Trimmed" removes AUR like releases, non-linux, and more minor distros)

* rpcs3
  * Initially released 14 years ago, PS3 released 18 years ago
  * 17.2k stars, 2.1k forks
  * https://repology.org/project/rpcs3/versions
    * ALT Linux
    * AUR
    * FreeBSD Ports
    * Gentoo GURU
    * LiGurOS
    * nixpkgs
    * openSUSE tumbleweed
    * pacstall
    * T2
    * Terra
  * Trimmed
    * nixpkgs
    * openSUSE tumbleweed
* shadps4
  * Initially released 21 months ago, PS4 released 11 years ago
  * https://repology.org/project/shadps4/versions
    * ALT Linux
    * AUR
    * nixpkgs
    * scoop
    * T2
  * Trimmed
    * nixpkgs
* ryujinx/ryubing
  * Initially released 7 years ago, switch released
  * 35k stars, 4k forks ([2024-10-01](https://web.archive.org/web/20241001085122/https://github.com/Ryujinx/Ryujinx))
  * https://repology.org/project/ryujinx/versions
    * AUR
    * Chocolatey
    * nixpkgs
    * scoop
    * solus (also on [GitHub](https://github.com/getsolus/packages/blob/main/packages/r/ryujinx/package.yml))
    * wikidata
  * Trimmed
    * nixpkgs
    * solus

If you can find a similarly modern emulator that has wide adoption across distros that'd be a more fair comparison and interesting to see.

Ryujinx/Ryubing's repo coverage looks pretty in line with popular emulators of the past 14 years. Appimages, Flatpak, and static single binary releases may explain the reduced need to package emulators within repo.

---

> Flathub also [lists](https://flathub.org/apps/io.github.ryubing.Ryujinx) Ryubing but it is an unverified flatpak ...

Being [unverified](https://docs.flathub.org/docs/for-users/verification) just means the Ryubing team aren't involved in it's maintenance. It's still a valid package that lives in the Flathub org on [GitHub](https://github.com/flathub/io.github.ryubing.Ryujinx) which is the important part to this discussion.

> ... and Flathub isn't the greatest legal model for app distribution ...

I find that wholly unfair.

https://github.com/user-attachments/assets/1a299df0-c3c9-4a91-988c-d4edaea63064

https://flathub.org/about

If you have issues with flathub packages submit an email.

---

> The statement given to the dolphin folks was that they needed approval from Nintendo in order to proceed.

This is misleading. Yes Valve said to Dolphin they had to come to an agreement with Nintendo.
The "why" is "a lawyer representing Nintendo of America requested Valve prevent Dolphin from releasing on the Steam store, citing the DMCA as justification."

The terms I referenced from their reasoning were "illegal circumvention" and use of "proprietary cryptographic keys", the same argument used in the recent DMCA. You've not actually addressed this.

---

Final statement:

I'm of the position that **if asked** we'll purge it from the cache and remove the nix expressions fully. Until then I think it should stay.
