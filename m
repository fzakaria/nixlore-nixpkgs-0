From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Sat, 30 May 2026 14:41:00 +0000
Message-ID: <524389.c4583124327@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4583124327
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I repro this on 26.05 but I haven't gotten it to race in a way that works.

What I find odd is that the mkswap unit does not directly declare a depency on the .device unit? It only has:

```
RequiresMountsFor=/dev/disk/by-partuuid
```

https://github.com/NixOS/nixpkgs/blob/de534dfef991d02afde7a95c8fff79e5fb6885a7/nixos/modules/config/swap.nix#L336

This seems wrong to me? I'd have expected it to depend on the specific device unit?

But then it's also the *device unit* which times out and the log clearly states that this what causes the .swap unit to fail:

```
May 29 20:01:51 THESEUS systemd[1]: dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2d097f36eax2dd602x2d48c3x2db732x2d5c176bdc0512.device: Job dev-mapper-dev\x2ddisk\x2dbyx2dpartuuid\x2d097f36eax2dd602x2d48c3x2db732x2d5c176bdc0512.device/start timed out.
May 29 20:01:51 THESEUS systemd[1]: Timed out waiting for device /dev/mapper/dev-disk-byx2dpartuuid-097f36eax2dd602x2d48c3x2db732x2d5c176bdc0512.
May 29 20:01:51 THESEUS systemd[1]: Dependency failed for /dev/mapper/dev-disk-byx2dpartuuid-097f36eax2dd602x2d48c3x2db732x2d5c176bdc0512.
May 29 20:01:51 THESEUS systemd[1]: Dependency failed for Swaps.
```

mkswap has already run long before this is printed and the mkswap unit isn't listed which appears to confirm my hypothesis that the dependency does not exist.

I'm very confused as to why the device unit times out though. Your clanker mentioned that the device apparently stays at `SYSTEMD_READY=0`. Do you have further information on where, when and why this would be set or whether this is even relevant at all and not just some hallucination?
