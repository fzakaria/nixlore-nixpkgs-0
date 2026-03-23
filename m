From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol: 3.1.1 -> 4.1.0
Date: Mon, 23 Mar 2026 13:14:39 +0000
Message-ID: <500680.c4110519346@nixpkgs.nixlore.dev>
In-Reply-To: <500680@nixpkgs.nixlore.dev>
References: <500680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500680#issuecomment-4110519346
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the module is already loaded it's skipped anyway, but is a convenience feature, akin to how sensors-detect works. (We have lots of users whose main issue is loading out-of-tree modules to enable fan control support, mostly on newer hardware.)

I think that would be better handled declaratively via people's NixOS configurations. (details on the wiki page linked earlier)

- `boot.extraModulePackages` to make out-of-tree kernel modules from packages available,
- `boot.kernelModules` to auto-load specified kernel modules on startup, and
- `boot.extraModprobeConfig` to specify options that should be passed when certain modules are loaded
