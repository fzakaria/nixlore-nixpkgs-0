From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Sun, 05 Apr 2026 22:58:37 +0000
Message-ID: <474935.c4189672621@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#issuecomment-4189672621
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using an AMD CPU with integrated GPU and GPU wattage does show up but CPU doesn't.

The upstream package added this feature in https://github.com/aristocratos/btop/commit/db0514fa325eecd3c3e8ff1357e2cde60c8da3c7. It requires that an additional capability be set, namely `cap_dac_read_search=+ep`.

In my opinion, such a capability is too wide reaching. So on my system, I set the permission of the required file using a `tmpfile` rule instead.

```nix
systemd.tmpfiles.rules = [
  "f /sys/devices/virtual/powercap/intel-rapl/intel-rapl:0/energy_uj 0444 root root -"
];
```

On my system, using an AMD CPU with iGPU and `btop-rocm`, I see the CPU power using the above method.
