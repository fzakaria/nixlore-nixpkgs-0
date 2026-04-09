From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 2.0.19 -> 2.1.1
Date: Thu, 09 Apr 2026 12:24:14 +0000
Message-ID: <494991.c4214170512@nixpkgs.nixlore.dev>
In-Reply-To: <494991@nixpkgs.nixlore.dev>
References: <494991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494991#issuecomment-4214170512
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the aarch64 failure. There are two unrelated things going on:

Upstream's `meson.build` has
```meson
hsi = get_option('hsi')
  .disable_auto_if(host_cpu != 'x86' and host_cpu != 'x86_64')
  .allowed()
```
and `data/tests/fwupdtool.sh` then assumes `fwupdtool security` returns 1 on non-x86. But our meson hook passes `-Dauto_features=enabled`, which overrides `disable_auto_if`, so HSI gets compiled in on aarch64 too and the command returns 0.
The same failure has been on Hydra since 2.0.17 ([build 315299509](https://hydra.nixos.org/build/315299509)). Fix is to add `(lib.mesonEnable "hsi" isx86)` so we match upstream's auto behaviour.

The remaining `fwupdmgr`/`fwupd`/`fwupdmgr-p2p` failures are the aarch64 ofborg builders claiming the `kvm` system feature without `/dev/kvm`, so qemu falls back to TCG. Cold daemon start then takes ~3 min (compiling quirks/hwdata into sqlite/xmlb), and even warmed it's ~30 s, which loses against:

- the 25 s GDBus client-side timeout on `StartServiceByName`
- the hardcoded 5 s `--timed-exit` in `fwupdmgr-p2p.sh`

Hydra's aarch64 builders do have KVM (daemon ready in <1 s) and only see issue 1. The test already declares `requiredSystemFeatures = [ "kvm" ]`, so I don't think we should cater for the misconfigured builders.

Pushed a commit to fix the first issue, VM test succeeded locally for aarch64.
