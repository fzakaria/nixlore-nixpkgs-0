From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Sun, 27 Jul 2025 14:11:18 +0000
Message-ID: <428803.c3124443850@nixpkgs.nixlore.dev>
In-Reply-To: <428803@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#issuecomment-3124443850
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to add a patch to add support for `services.displayManager.sessionPackages` and `services.displayManager.defaultSession`?

I think it's the following lines that need changing:

https://github.com/pop-os/cosmic-greeter/blob/1d1a757c678de74d0f06d5c1a2cdcfa2aa832cdc/src/greeter.rs#L130-L144

Actually, wait, it looks like it _should_ already be finding them.

https://github.com/NixOS/nixpkgs/blob/140a6b4522f396cabf7d91b1ea2a11f063d02126/nixos/modules/services/display-managers/default.nix#L237-L239

already adds the session files to `XDG_DATA_DIRS`, which cosmic-greeter should be searching.

---

~~Figured it out; opening PR.~~ Never mind, that's not it.

--- 

After a thorough analysis of why the session switcher might not be working properly, I have figured out the reason I can't figure it out is because it actually does work properly. I added `services.desktopManager.plasma6.enable = true;` to my COSMIC DE config and was able to use the session switcher to switch to KDE plasma 6. I am writing this in plasma right now, launched from cosmic-greeter. I think this can be closed?
