From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 24 Aug 2026 09:42:15 +0000
Message-ID: <553430.c5393431874@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5393431874
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i set `enableSystemd = false` this forcefully adds `elogind` to my closure, which adds `eudev` to my closure, which means that `pipewire` is absolutely still built with `systemd` and all of its functionality including logind and udev support, which means `enableSystemd` doesn't actually do anything.

> What is the actual use case here?

- `pipewire.override { enableSystemd = false; }` - the user runs `eudev` + `elogind` on their system and gets full functionality
- `pipewire.override { enableSystemd = false; logindSupport = false; }` - the user runs `eudev` without `elogind`, so we disable the unused seat/session functionality but retain dynamic hardware detection, dropping `elogind` from the closure
- `pipewire.override { enableSystemd = false; logindSupport = false; udevSupport = false; }` - the user runs a minimal device manager like `mdevd` and doesn't require any seat/session or device hotplugging support, dropping both `elogind` and `eudev` from the closure
- `pipewire.override { enableSystemd = false; logindSupport = false; udev = libudev-zero; }` - the user doesn't run `elogind`, forgoing seat/session support, but is running a device manager with `libudev-zero` compatibility , such as `mdevd`, `gardendevd`, `mdev` (`pkgs.busybox`), or `keventd` (`pkgs.finit`), meaning they still get full hotplugging support while dropping both `elogind` and `eudev` from their closure

---

your line of questioning has made me realize this PR needs a minor change - before this PR `eudev` is quietly pulled in but after this PR it would not be when `logindSupport` is `false`. i will push a fix which makes this dependent explicit instead of implicit shortly. thank you.
