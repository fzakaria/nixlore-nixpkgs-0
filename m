From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2025-08-28
Date: Sun, 07 Sep 2025 09:18:13 +0000
Message-ID: <437955.c3263613682@nixpkgs.nixlore.dev>
In-Reply-To: <437955@nixpkgs.nixlore.dev>
References: <437955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437955#issuecomment-3263613682
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the 6.12.44 kernel updates makes the Godot game engine entirely unusable on my system, a Linux x86_84, amdgpu machine.

After a full week of manually bisecting a consistent reproducible full system crash from a [Godot](https://godotengine.org/) project, I managed to track it down to this PR, or specifically:

[linux_6_12: 6.12.43 -> 6.12.44](https://github.com/NixOS/nixpkgs/pull/437955/commits/b98378bf28d97644078e1c56d10dc7819d643cbf)

The crash this causes makes the full system unusable shortly after attempting close a Godot test window. I would take a screenshot as the graphical glitch is quite noticeable, but obviously the entire system is entirely unresponsive.

I'm well aware that Kernel updates are quite large, and the [changelist](https://lwn.net/Articles/1035514/) for this minor update is no exception, but I'm not sure where to go from here...

---

I would note, moving to nixos-unstable does not resolve the issue. It persists there as well.
