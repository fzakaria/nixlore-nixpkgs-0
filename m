From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Sun, 15 Feb 2026 10:42:58 +0000
Message-ID: <463029.c3904201110@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3904201110
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on nixos-unstable, had to fix the mocks of some unit tests that had been added/changed in the mean time.

`nixosTests.nixos-rebuild-target-host` succeeds without changes.

`nixosTests.nixos-rebuild-target-host-interrupted` failed with `systemd-ssh-generator[1387]: Failed to query local AF_VSOCK CID: Cannot assign requested address`, which [appears to be a systemd bug fixed in more recent systemd version](https://patchwork.yoctoproject.org/project/oe-core/patch/20260115132728.3570868-1-adam.duskett@amarulasolutions.com/). Staging had unrelated build errors. Staging-next also already has the required update, but there `nixosTests.nixos-rebuild-target-host` runs out of resources even without the changes in this PR.

I suspect the changes in this PR are still in shape, but let's keep it in draft until the problems on the target branches are fixed so we can merge with more confidence.

In other words lets re-test this when https://nixpk.gs/pr-tracker.html?pr=472008 has made it to nixos-unstable (and likely another staging cycle after that)
