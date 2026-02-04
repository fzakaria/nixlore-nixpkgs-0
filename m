From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.2.4 -> 7.2.6
Date: Wed, 04 Feb 2026 19:45:52 +0000
Message-ID: <486508.r3753023011@nixpkgs.nixlore.dev>
In-Reply-To: <486508@nixpkgs.nixlore.dev>
References: <486508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486508#pullrequestreview-3753023011
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cherry-picked the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/e6eae2ee2110f3d31110d5c222cd395303343b08):

- [x] `nixosTests.virtualbox.headless` builds/passes
- [x] `nixosTests.virtualbox.host-usb-permissions` builds/passes
- [ ] `nixosTests.virtualbox.net-hostonlyif` does not build/pass
- [x] `nixosTests.virtualbox.simple-cli` builds/passes
- [ ] `nixosTests.virtualbox.simple-gui` does not build/pass
- [x] `nixosTests.virtualbox.systemd-detect-virt` builds/passes

I cherry-picked the commit onto [current `nixos-25.11`](https://github.com/NixOS/nixpkgs/tree/e576e3c9cf9bad747afcddd9e34f51d18c855b4e):

- [x] `nixosTests.virtualbox.headless` builds/passes
- [x] `nixosTests.virtualbox.host-usb-permissions` builds/passes
- [ ] `nixosTests.virtualbox.net-hostonlyif` does not build/pass
- [x] `nixosTests.virtualbox.simple-cli` builds/passes
- [ ] `nixosTests.virtualbox.simple-gui` does not build/pass
- [x] `nixosTests.virtualbox.systemd-detect-virt` builds/passes
- [x] VirtualBox itself starts fine (tested with plasma6/X11)
- [x] A VM with NixOS 25.11 inside runs fine
- [x] The problem fixed in https://github.com/NixOS/nixpkgs/pull/472783 no longer exists
- [x] 3D acceleration works (tested with plasma6 desktop effects inside the guest)

Note that the failing vm tests also fail on [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/e6eae2ee2110f3d31110d5c222cd395303343b08) (at least on my machine), so that doesn't indicate a problem.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
