From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Fri, 08 May 2026 06:55:20 +0000
Message-ID: <493438.c4404235605@nixpkgs.nixlore.dev>
In-Reply-To: <493438@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#issuecomment-4404235605
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wlroots_0_18 can now be removed. Gamescope was the last package utilizing wlroots_0_18; however, it merely used `wlroots_0_18.buildInputs` to pull in dependencies, while in practice, it relies on its own locally compiled subprojects.

```
~/nixpkgs (qt6-cpeditor)> rg wlroots_0_18
pkgs/top-level/all-packages.nix
9514:    wlroots_0_18

pkgs/development/libraries/wlroots/default.nix
165:  wlroots_0_18 = generic {

pkgs/by-name/ga/gamescope/package.nix
45:  wlroots_0_18,
162:    wlroots_0_18.buildInputs

```
