From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Thu, 21 Aug 2025 20:42:16 +0000
Message-ID: <435407.r3142215465@nixpkgs.nixlore.dev>
In-Reply-To: <435407@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#pullrequestreview-3142215465
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be done the way `systemd.settings.Manager` was done:

https://github.com/NixOS/nixpkgs/blob/874be15f3c74c7d15cb804e485428fd444f8755f/nixos/modules/system/boot/systemd.nix#L409-L419

For one thing, systemd conf files are *not* exactly the same as INI, as close as they might be. So the `utils.systemdUtils.unitOptions.unitOption` type, and the `utils.systemdUtils.lib.attrsToSection` function are the correct ones to use.

And we decided with `settings.Manager` that it was probably better to just explicitly have `settings.Manager` as the option, rather than having `settings` as an `attrsOf` of sections, because that config file allows only the one section. It's just a little more specific, leaves less room for people to mistakenly use the wrong section name, and still allows us to switch to `attrsOf` for more sections in the future if systemd ever adds more sections to that conf file. I suggest we do the same here for logind.
