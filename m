From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lustrate: init module, for systemd initrd
Date: Mon, 13 Apr 2026 17:03:20 +0000
Message-ID: <509036.c4238212103@nixpkgs.nixlore.dev>
In-Reply-To: <509036@nixpkgs.nixlore.dev>
References: <509036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509036#issuecomment-4238212103
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing to a VPS without being able to use the installer or a custom disk image is definitely important. The usual thing for this is [kexec](https://nixos.org/manual/nixos/stable/#sec-booting-via-kexec), which can serve as an installation environment for these scenarios, and can be automated. We have official images for this, and nixos-community has [stripped down <500 MiB ones](https://github.com/nix-community/nixos-images/releases) more likely to fit on RAM-constrained environments and with tooling for network deployment. nixos-anywhere uses those to do fully automated remote installs, so other tools should be able to do the same.

It's also possible to build even smaller custom installation images on the local or target system that boot into a minimal stage 1 bootstrap system, either through kexec or by copying to /boot like nixos-infect does now. You could configure stage 1 with networking and FS / Nix / installer tools to create an installation from there, driven manually or automatically. [Storage target mode](https://www.freedesktop.org/software/systemd/man/260/systemd-storagetm.service.html) and running install tools on the local machine could also work if you have a fast connection to the remote end. This is potentially the kind of thing that could be upstream as part of a NixOS rescue environment.

To be clear, the goal here isn't to remove lustration itself, but to switch to a new boot process that has never supported it. The new stage 1 has already been pretty widely used for years at this point, and I hadn't heard lustration come up other than @dramforever mentioning it once or twice. Due to the limitations @dramforever mentioned, our efforts to get bash out of the default boot process, and the focus on systemd-native solutions, we definitely wouldn't want this enabled by default, so some changes downstream are unavoidable.

For immediate 1:1 compatibility, I think vendoring @dramforever's service in a file that generated configs import would be a reasonable path for nixos-infect / nixos-bite. That's better than disabling systemd stage 1 altogether, since scripted stage 1 is due for removal. But long term, I think migrating to one of the alternatives mentioned should be possible without affecting the basic end user experience, and would give a more consistent and flexible installation flow independent of the distro being replaced.

> @ElvishJerricco did anyone reach out to @elitak and give a heads up that we were going to break `nixos-infect` for future versions of `nixos`?

This was an oversight. From my point of view, the installer, image deployment, and kexec were much more common use cases. Thanks to @dramforever for sending a PR there. I'll also make sure to mention this when announcing the change on Discourse.
