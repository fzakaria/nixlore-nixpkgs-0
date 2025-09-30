From: "Kyesarri" <Kyesarri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.steam.enable: Not launching at all
Date: Tue, 30 Sep 2025 10:54:43 +0000
Message-ID: <447318.c3351359576@nixpkgs.nixlore.dev>
In-Reply-To: <447318@nixpkgs.nixlore.dev>
References: <447318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447318#issuecomment-3351359576
X-GitHub-Login: Kyesarri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the option

`services.xserver.videoDrivers = ["nvidia"];`

was causing the issues for my config, however I had also disabled my "virt" module:
https://git.galing.org/kel/nixos/src/branch/master/home/virt/default.nix

along with lots of other changes, rebuilds and garbage collections.

It's too late in the day for me to finger point, perhaps try disabling anything related to virtualization in your configs. misc.nix looks to have plenty there!

https://github.com/user-attachments/assets/1d13997b-1a17-4a98-867d-354b4dedb682

edit: Please reboot your system after making changes too, I remember when trying to launch steam after rebuilds / updates it would fail to launch.
