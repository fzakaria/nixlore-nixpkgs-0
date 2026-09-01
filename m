From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: assert that `extraVeth` names aren't too long
Date: Tue, 01 Sep 2026 10:35:12 +0000
Message-ID: <557511.c5492644852@nixpkgs.nixlore.dev>
In-Reply-To: <557511@nixpkgs.nixlore.dev>
References: <557511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557511#issuecomment-5492644852
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed by reading `nixos/modules/virtualisation/nixos-containers.nix`; not built, since this is an eval-time assertion.

  The bound looks right and I checked why: the `extraVeths` attribute name is used verbatim as the device name on both sides — `ip link del dev ${name}`,
  `ip link set dev "${name}" master ...`, and `nspawnExtraVethArgs = name: cfg: "--network-veth-extra=${name}"` with no host/container split — so no prefix
  eats into the budget, and the kernel's 15-character interface name limit applies directly. `<= 15` is the correct limit here.

  question (non-blocking): the same constraint exists one layer up and this doesn't cover it. The module builds its default pair as `ve-$INSTANCE` /
  `vb-$INSTANCE`:

  ```
  ip link del dev "ve-$INSTANCE"
  ifaceHost=ve-$INSTANCE
  ```
  With the `ve-` prefix, a container name longer than 12 characters produces an interface name over the limit — the same failure this assertion is meant to
  prevent, just from a different input. Was that left out deliberately (separate concern, separate PR), or is it simply not hit as often in practice?

  Not a blocker either way — this PR strictly improves things as it stands.

  Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). I read the module and traced how the names reach `ip link` and
  `systemd-nspawn` myself; the reasoning above is mine.
