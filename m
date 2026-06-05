From: "rptb1" <rptb1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: Installing NixOS makes other NixOS installation unbootable
Date: Fri, 05 Jun 2026 16:21:51 +0000
Message-ID: <528133.c4633469832@nixpkgs.nixlore.dev>
In-Reply-To: <528133@nixpkgs.nixlore.dev>
References: <528133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528133#issuecomment-4633469832
X-GitHub-Login: rptb1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I'm 100% in agreement that this should be fixed, I really have to wonder what reasons you'd have to install two versions of NixOS vs. using specialisations.

Specifically, in this case, running `nixos-rebuild swap` to go to version 26 from within a Gnome terminal at some point kills your Gnome Shell, including the terminal session running the rebuild.  Did it complete successfully or not?  Can't see.  Did nixos-rebuild get a SIGHUP and die part way through?  Can't tell.  Is my NixOS broken?  Don't know.  Fortunately, my NixOS is 100% reproducible from /etc/nixos/configuration.nix (yay NixOS) so I'll build another one.  The new one worked, but it broke the boot for the old one.

There are no doubt other ways to deal with this, if you already know a lot about the internals, but the fact that `nixos-install(configuration.nix) -> the same working system` is a killer feature that works.  It's a bit ironic that it's a destructive operation. :)

I imagine there's a use case for anyone testing or developing the NixOS installation process itself, or the filesystem management of /nix etc. on a multi-root system, though of course VMs can work.  They're often not as convenient as a chroot though, I find.
