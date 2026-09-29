From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grist: gVisor error when using grist
Date: Tue, 29 Sep 2026 22:21:34 +0000
Message-ID: <567132.c5900214851@nixpkgs.nixlore.dev>
In-Reply-To: <567132@nixpkgs.nixlore.dev>
References: <567132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567132#issuecomment-5900214851
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data point, in case it helps narrow down the `noexec` theory: `services.grist` with the default gVisor sandbox (`GVISOR_FLAGS=-rootless`, `DynamicUser`, grist-core 1.7.19 / gvisor 20260406.0 from nixos-unstable, on a nixos-26.05 KVM VPS) works here — documents open, formulas evaluate, cells can be edited.

Mount options on that host:

```
/ rw,relatime,discard=async,space_cache=v2,subvolid=256,subvol=/root
/nix rw,relatime,discard=async,space_cache=v2,subvolid=258,subvol=/nix
```

`/tmp` is not a separate mount (it's on `/`), and neither `/` nor `/nix` is `noexec`. So this is consistent with `noexec` on `/` being what breaks it for you, though it doesn't prove it.
