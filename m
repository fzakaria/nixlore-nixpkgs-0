From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome: Ordering Cycle
Date: Fri, 07 Nov 2025 12:25:59 +0000
Message-ID: <459304.c3502274964@nixpkgs.nixlore.dev>
In-Reply-To: <459304@nixpkgs.nixlore.dev>
References: <459304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459304#issuecomment-3502274964
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that the cycle is deterministic, but what breaks is not. With more cores and / or more memory in the VM, it ends up trying to start more things at once, and it finds more ways to trigger the cycle. When systemd finds a cycle, it just removes the job whose dependency chain included a cycle. So the result is that the job that gets removed is non-deterministic. In a VM with fewer cores / less memory, the only job that gets removed is `gnome-initial-setup-first-login.service/start`, which isn't fatal so the GUI starts up functionally. But with more cores / more memory, a bunch of other jobs end up trying to start first and a bunch of them end up being removed by systemd, completely breaking the GUI.

Looks like the deps were mixed up in the module compared to what upstream wants. Fix here: https://github.com/NixOS/nixpkgs/pull/459443
