From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Fri, 26 Jun 2026 21:56:44 +0000
Message-ID: <535825.c4813701546@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4813701546
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious why in `generic.nix` we can use `features ? {}` but not in `build.nix`, which is the origin of my error. FYI, here is its response:

Because the two files use the `features` parameter in fundamentally different ways.

In `generic.nix`, `features` is the user's **additions on top of hardcoded defaults**:

```nix
features ? { },
...
kernelFeatures = lib.foldr (x: y: (x.features or { }) // y) (
  {
    efiBootStub = true;        # ← always present
    netfilterRPFilter = true;  # ← always present
    ia32Emulation = true;      # ← always present
  }
  // features   # ← user additions merged on top
) kernelPatches;
```

So even when `features = {}` (the default), `kernelFeatures` is always `{ efiBootStub = true; netfilterRPFilter = true; ia32Emulation = true; }`. The passthru never ends up with an empty set. `features ? {}` in `generic.nix` means *"no extra features beyond the built-in defaults"* — the defaults are always there.

In `build.nix`, there are **no hardcoded defaults at all** — the parameter is forwarded as-is. So `features ? {}` means *"empty set, full stop"*. If the passthru exposes `{}`, downstream code like the systemd-boot assertion sees a present-but-empty set and breaks.

In short: `generic.nix` can safely use `features ? {}` because `{}` gets merged into a set that already has the three defaults. `build.nix` cannot, because `{}` would be the entire set.
