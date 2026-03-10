From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: unknown option `--no-link'
Date: Tue, 10 Mar 2026 21:27:12 +0000
Message-ID: <494065.c4034583910@nixpkgs.nixlore.dev>
In-Reply-To: <494065@nixpkgs.nixlore.dev>
References: <494065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494065#issuecomment-4034583910
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@thiagokokada](https://github.com/thiagokokada) do you think this also fixes `nixos-rebuild build-vm --flake "./#<config-name>" --specialisation <specialisation-name>` ignoring the specialisation, or should I open a separate issue?

I don't think this is an issue with `nixos-rebuild-ng` to be honest. `config.system.build.vm` replaces the bootloader that the user set with SeaBIOS with no menu to select which specialisation to boot. The only real bug here is maybe that we should show a message that this option doesn't work with `build-vm`.

Maybe `nixos-rebuild build-vm` target could accept the specialisation as a parameter or something to boot instead of the default, but this is more of a change at the `config.system.build.vm` (and a small change in `nixos-rebuild-ng`).

As a workaround, maybe try using `nixos-rebuild build-vm-with-bootloader` instead? I assume it may show the bootloader (it is not working in my system for some reason).
