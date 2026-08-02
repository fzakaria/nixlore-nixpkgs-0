From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 02 Aug 2026 23:08:08 +0000
Message-ID: <479026.c5160787874@nixpkgs.nixlore.dev>
In-Reply-To: <479026@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#issuecomment-5160787874
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I had a look, and I don't _think_ (but do correct me if I'm wrong) there's any precedent for specify polkit rules as part of a package's output, which I suppose makes sense.

I know there are some packages that install polkit rules, but they don't actually do anything. It's similar to having udev rules in a package (for instance, one I maintain: [game-devices-udev-rules](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ga/game-devices-udev-rules/package.nix). It doesn't do anything on its own, but if you add it to `services.udev.packages`, the rules are applied.) Doesn't look like something similar exists for polkit. So packages that have polkit rules, it's probably assumed they're consumed in a module.
