From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.105.06808 -> 1.105.16954
Date: Fri, 17 Oct 2025 13:42:36 +0000
Message-ID: <452801.c3415680343@nixpkgs.nixlore.dev>
In-Reply-To: <452801@nixpkgs.nixlore.dev>
References: <452801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452801#issuecomment-3415680343
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/310133294/nixlog/1:
```
wayland # [   12.613531] systemd-coredump[964]: Process 825 (.cage-wrapped) of user 1000 dumped core.
```
Reverting 1999606c8ce9812841cbf6f3cd98c05de73679d9 ("cage: 0.2.0 -> 0.2.1", cc @alyssais) seems to unbreak the `nixosTests.vscodium.wayland` failure.

https://github.com/user-attachments/assets/6f761c63-4015-479b-a1c7-faf9b33199c7

Since this is already failing [on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.vscodium.wayland.x86_64-linux) I think I will not block on merging this...
