From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: Graphical NixOS installation fails
Date: Thu, 20 Aug 2026 07:45:57 +0000
Message-ID: <553961.c5352955987@nixpkgs.nixlore.dev>
In-Reply-To: <553961@nixpkgs.nixlore.dev>
References: <553961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553961#issuecomment-5352955987
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case somebody else is trying to work around this like me: I was [thinking](https://github.com/NixOS/nixpkgs/blob/8121a942bb46c132dedc5f6c9fba1a9f73dfd58e/nixos/modules/virtualisation/virtualbox-guest.nix#L10) I can set `boot.kernelPackages` to some older version (6.12?), but alas, [this](https://github.com/NixOS/nixpkgs/blob/391b592eb44808b3bd0cb80bb71b63a5a118b8bb/nixos/modules/tasks/filesystems/vboxsf.nix) little bugger won't have it. Ended up forcing `boot.supportedFilesystems.vboxsf` to false and manually placing an old package in `system.fsPackages`.
