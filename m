From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Mon, 08 Sep 2025 23:35:59 +0000
Message-ID: <440671.c3268355019@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3268355019
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to add the symlink to the binary as it's located under lib but the path is searched under bin. Feel free to move it or reuse the symlink approach.
>
>      wrapProgram $out/bin/nrfutil ${wrapProgramArgs}
>
>      # Just symlink plugin-probe-worker into bin
>      ln -s $out/lib/nrfutil-device/plugin-probe-worker $out/bin/plugin-probe-worker

hmm, this should've been working already. In the last patch, I explicitly tried to add `$out/lib/nrfutil-device` to `$PATH` in order for the `nrfutil` executable to find it. I am trying to avoid putting it in `$out/bin` so it doesn't pollute the environment of the user when they are not supposed to invoke that binary directly. I think this is the idea behind upstream distributing it in `lib` in the first place.

Could it be that you have a copy of `plugin-probe-worker` in `~/.nrfutil` somewhere, and that `nrfutil` prefers that instead of the one from `$PATH`?

In any case I'll poke around some more to see if there's a better way :)

EDIT: tried using a different envvar, might work better now

> One additonal thing is HW access to USB. It fails on the permissions of device it attempts to access.
>
> Best would be to install the udev rules from JLink segger-jlink-810/lib/udev/rules.d/99-jlink.rules

The udev rules are already packaged as a standalone package `nrf-udev`. I thought there was already a module for this, but apparently not. For nixos, I think the relevant configuration (without a nrfutil-specific module) would be `services.udev.packages = [ pkgs.nrf-udev ]`. I might add one in a future pr, but for now that line should do it.

> If you want I can also test more of the tools and run it on the aarch64 to verify if there are any other issues due to the platform

If you have the means to do so, please do. I do not have any native aarch64 hardware at hand, so that would be great!
