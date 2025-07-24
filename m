From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Thu, 24 Jul 2025 16:27:10 +0000
Message-ID: <426765.c3114101270@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3114101270
X-GitHub-Login: ndrwstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think I found a working solution for anyone currently affected. I'm not sure it's the "best" way, but it did get me to a nixos system that would rebuild as I expected it to.

1. Boot as normal, run calamares installer until it fails as normal.
2. Find the future root of your nixos system, which calamares creates at `/tmp/calamares-root-<identifier>`.
3. Edit `/tmp/calamares-root-<id>/etc/nixos/configuration.nix`, adding `initialPassword = "<temp password>";` to the user definition. (I think you might also be able to use just passwd to set it, but that's not what I did).
4. Edit `/tmp/calamares-root-<id>/etc/nixos/hardware-configuration.nix` by commenting out the line `boot.extraModulePackages = [ pkgs.broadcom-sta ];`
5. Run `sudo nixos-install --root /tmp/calamares-root-<id>`. It will prompt you to create a root password during the install.
6. Reboot. My user was available and I could use my normal flake and nixos tools to manage the system from there.

I hope this problem is fixed in the future, but otherwise, I hope this helps anyone who is trying to newly install nix on a Mac with broadcom; I'll leave this open for a short time because I suspect someone more knowledgeable might be able to provide a better solution then what I did?
