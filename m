From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 20 Apr 2026 16:15:09 +0000
Message-ID: <498612.c4282463387@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4282463387
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Right, this was a nothing-burger
2. This is fine, right now the evaluation fails if `.open` is null, which is the case for datacenter (I've added a PR for the open kmods https://github.com/NixOS/nixpkgs/pull/511778). This can be easily addressed by just rebasing and merging that PR after this (so it can be ignored here).
3. Yep this seems fine.
4. `NV_BUILD_SUPPORTS_HMM` is in fact not relevant anymore, it is enabled via `CONFIG_HMM_MIRROR` and `CONFIG_DEVICE_PRIVATE` and should be cleaned out.
