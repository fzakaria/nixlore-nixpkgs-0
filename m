From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 259.5 -> 260.1
Date: Thu, 19 Mar 2026 04:43:33 +0000
Message-ID: <501049.rc2957824708@nixpkgs.nixlore.dev>
In-Reply-To: <501049@nixpkgs.nixlore.dev>
References: <501049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049#discussion_r2957824708
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-homed.nix b/nixos/tests/systemd-homed.nix

Is it possible to keep the test like it was? In my opinion I think testing first boot prompt is important, it has some very specific launch conditions and it's good to make sure they don't get accidentally skipped.

From the [git logs](https://github.com/systemd/systemd/commits/main/src/firstboot/firstboot.c) the only thing I can see that needs to be changed for v260 is removing the "press any key to proceed", since that was removed in https://github.com/systemd/systemd/commit/bedcce1a1f13a84126b9d8e8d9120ef8db515d4b, everything else looks like it was part of v259 and earlier. I'm running a local rebuild to see if it works with just this change but it will take a while because it has to rebuild the world it seems.
