From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bootvine: init NixOS module
Date: Wed, 11 Nov 2026 15:27:07 +0000
Message-ID: <586741.c6799882095@nixpkgs.nixlore.dev>
In-Reply-To: <586741@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741#issuecomment-6799882095
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason not to use [the `.service` file upstream](https://codeberg.org/wvhulle/bootvine/src/branch/main/bootvine/system-files/systemd)?

@HigherOrderLogic 

that would be possible, of course. i chose not to do that for multiple reasons:

- the upstream module files are less inspectable compared to all other nixos modules we have in nixpkgs, because we would mix the .nix part of the module definitions with the .unit files from the folder, so the information is split across multiple files with different syntax
- the splitting also involved overriding on systemd-unit-level which is more complicated to read/understand
- the upstream module files expect a /etc/bootvine config. i did not like that as we can simply provide one from the nix store on the command line (as many services do).
- i also found it unsound that the upstream unit files expect `/usr/bin/bootvine` to exist, while we can simply refer to the exe directly from the nix store, like the majority of nixos services does.

The service files look more useful for legacy distros than NixOS.
