From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.appliance-repart-image-verity-store: /sysusr/usr never mounts after dm-verity setup
Date: Thu, 19 Nov 2026 03:10:57 +0000
Message-ID: <590206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590206
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.appliance-repart-image-verity-store` fails on Hydra and locally. The initrd sets up the dm-verity device for the store, but `/sysusr/usr` never mounts, so boot hangs until the test times out.

### Hydra

- Last success: https://hydra.nixos.org/build/346862017 (nixpkgs e158d9ed9b51, 2026-09-26)
- First failure: https://hydra.nixos.org/build/347299646 (nixpkgs 81a3b1f4c056, 2026-09-28)
- Latest failure: https://hydra.nixos.org/build/353382406

That range includes systemd 261.2 -> 261.3 (#565130). I haven't bisected it.

### Local run

nixpkgs 91047101b994 (systemd 262, Linux 6.18.64), with unrelated Amazon image changes on top. Plain master from 2026-11-18 fails the same way and ends with `Dependency failed for /sysusr/usr.`

```
systemd-veritysetup-generator[63]: Using data device /dev/disk/by-partuuid/bcff4351-31c6-b156-e1e4-2ba86c67db30 and hash device /dev/disk/by-partuuid/c9d651c8-2f5b-2ba7-ce7f-ad39ba0f77ca for usr.
systemd[1]: Found device /dev/disk/by-partuuid/c9d651c8-2f5b-2ba7-ce7f-ad39ba0f77ca.
systemd[1]: Found device /dev/disk/by-partuuid/bcff4351-31c6-b156-e1e4-2ba86c67db30.
systemd[1]: Starting Integrity Protection Setup for usr...
systemd[1]: Finished Integrity Protection Setup for usr.
systemd[1]: Reached target Local Verity Protected Volumes.
systemd[1]: Mounting /sysroot...
systemd[1]: Mounted /sysroot.
systemd-sysroot-fstab-check[138]: Using verity usr device /dev/mapper/usr.
```

Nothing ever logs `Mounting /sysusr/usr`.

### The image looks right

The partition UUIDs match the two halves of the `usrhash=` in the UKI:

```
usrhash=bcff435131c6b156e1e42ba86c67db30c9d651c82f5b2ba7ce7fad39ba0f77ca
store         uuid=BCFF4351-31C6-B156-E1E4-2BA86C67DB30  type=usr-x86-64
store-verity  uuid=C9D651C8-2F5B-2BA7-CE7F-AD39BA0F77CA  type=usr-x86-64-verity
```

cc @nikstur @willibutz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590206
