From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: no mouse/keyboard input: Permission denied
Date: Mon, 27 Oct 2025 12:47:17 +0000
Message-ID: <455737.c3451112321@nixpkgs.nixlore.dev>
In-Reply-To: <455737@nixpkgs.nixlore.dev>
References: <455737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455737#issuecomment-3451112321
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BIG THANKS TO K900 FOR THE FIX!
@devusb a fix has been found:
1. First this should be a module bug issue, not a package bug, oops
2. I had to add my user to the `uinput` group, not `input`
3. I had to set `hardware.uinput.enable = true;`
4. The line `boot.kernelModules = [ "uinput" ];` in the [nix module](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/networking/sunshine.nix) should be replaced with the line above; `hardware.uinput.enable = true;`

Uinput is for virtual devices. Hardware.uinput.enable option creates the group and then you have to add the user to that group. `boot.kernelModules = [ "uinput" ];` is apparently redundant if `hardware.uinput.enable = true;` is already set.
