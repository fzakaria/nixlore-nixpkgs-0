From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable runtime PM on device add too
Date: Fri, 13 Nov 2026 06:02:02 +0000
Message-ID: <587067.c6845516457@nixpkgs.nixlore.dev>
In-Reply-To: <587067@nixpkgs.nixlore.dev>
References: <587067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587067#issuecomment-6845516457
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing this on the GA401, and for reproducing it with `udevadm trigger --action=add` — that is the failure mode: the driver is already bound when udev coldplugs, so only `add` is replayed.

On `add` before bind: intended. The same event also runs before a driver binds during normal coldplug, so `power/control` can be set earlier there. The device stays active without a bound driver, as you saw, and the bind rule sets the same value again once it probes.

Good to know about `90-supergfxd-nvidia-pm.rules`. The `99-local.rules` entry matches `add` as well, so it covers that case regardless of supergfxd's bind-only rule; changing supergfxd's copy would be a separate PR.

AI disclosure: drafted with OpenCode (DeepSeek V4.1 Flash).
