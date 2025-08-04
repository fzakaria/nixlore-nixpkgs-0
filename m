From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 17:01:59 +0000
Message-ID: <428972.c3151594964@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3151594964
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autovt@tty1.service` should be pulled in to `getty.target` [as long as `console.enable` is switched on and `systemd.services.display-manager.enable` isn’t](https://github.com/NixOS/nixpkgs/blob/ae82e8bd3154c9cff3b6128c103183808709573d/nixos/modules/services/ttys/getty.nix#L151-L158). Maybe:

* You have `console.enable = false;`, perhaps via `boot.isContainer`.
* You’re aliasing `autovt@.service` to something other than `getty@.service`, perhaps through another module (KMSCON?).
* Something is switching on `systemd.services.display-manager.enable` for you (other than third party modules, looking at [the default](https://github.com/NixOS/nixpkgs/blob/ae82e8bd3154c9cff3b6128c103183808709573d/nixos/modules/services/display-managers/default.nix#L254-L268) and your statement of not enabling a DM, maybe `services.xserver.displayManager.xpra.enable`? That isn’t exactly a display manager and probably shouldn’t be included in the condition…).
* You’re not importing every NixOS module.
* `getty.target` isn’t working properly somehow?
