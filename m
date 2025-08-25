From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild{,-ng}: profile is set to current even if activation fails
Date: Mon, 25 Aug 2025 17:36:46 +0000
Message-ID: <436826.c3221147777@nixpkgs.nixlore.dev>
In-Reply-To: <436826@nixpkgs.nixlore.dev>
References: <436826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436826#issuecomment-3221147777
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wary of changing this because since `nixos-rebuild` did this for such a long time I am sure there are people relying on this behavior (e.g., some activation script failing but they still expect that the new build is switched).

Heck, I had my fair share of systemd services failing activation (looking at you `fwupd`) after the switch but I still ended up with the newly activated system.

The change itself is fairly easy though, I think we can just move the Nix profile set after the system activation.
