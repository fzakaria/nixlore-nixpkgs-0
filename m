From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: Crashes when opening font panel
Date: Mon, 20 Apr 2026 15:44:11 +0000
Message-ID: <484771.c4282249938@nixpkgs.nixlore.dev>
In-Reply-To: <484771@nixpkgs.nixlore.dev>
References: <484771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484771#issuecomment-4282249938
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have similar behavior (inkscape crashes when opening the font list dropdown, or also the "Text and Font" tab).

I'm on NixOS with nixos-unstable (currently 2026-04-14). I'm using home-manager with `fonts.fontconfig.enable=true`. I'm running inkscape 1.4.3.

I've traced the crash to package [arkpandora_ttf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ar/arkpandora_ttf/package.nix). With this pkg in `home.packages`, inkscape crashes. With that pkg removed, inkscape is OK. I suppose this is a bug _somewhere_ (inkscape? libpango?), but I'm mostly just adding this comment to assist anyone else with the same issue: try removing some fonts (and perhaps clearing the fontcache as described above, though I did not need to do that).
