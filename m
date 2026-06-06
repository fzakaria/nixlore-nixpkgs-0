From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Sat, 06 Jun 2026 21:33:11 +0000
Message-ID: <524389.c4640418063@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4640418063
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the workaround in a form that can be applied generically as a module:

```
{ config, lib, ... }:

systemd.services = lib.genAttrs' (builtins.filter (sw: sw.randomEncryption.enable) config.swapDevices) (sw: {
  name = "mkswap-" + sw.deviceName;
  value = {
    script = lib.mkAfter ''
      udevadm trigger ${sw.realDevice}
    '';
  };
});
```

See also the previous upstream issue https://github.com/systemd/systemd/issues/10179 and fix https://github.com/systemd/systemd/pull/15836 (further explanation at https://systemd.io/BLOCK_DEVICE_LOCKING/). I tried wrapping `mkswap` in `flock(1)` which should be equivalent, but that didn't help in my case.
