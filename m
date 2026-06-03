From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 18:10:18 +0000
Message-ID: <527478.c4615389922@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4615389922
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I will have to put a filesystem on /dev/mapper/cryptkey and put /keyfile in there, where will this filesystem be mounted?

Just to be clear, my suggestion about doing `boot.initrd.systemd.services.zfs-import-rpool.after = [ "cryptsetup.target" ];` does not require this. That suggestion is about avoiding using `/dev/mapper/cryptkey` as a systemd unit (since that unit won't be active by default, thanks to the weird upstream udev rule) and instead just relying on the cryptsetup service being done. With that, you can still let `zfs-import-rpool.service` use `/dev/mapper/cryptkey` as your keylocation.

That said, if you want to use the device dependency like IMO you should be able to, you would have to reverse the rule. I *think* this will do it:

```nix
boot.initrd.services.udev.packages = [
  (pkgs.writeTextFile {
    # We need to be after 99-systemd.rules, so we bump to A0-*
    name = "A0-local.rules";
    destination = "/etc/udev/rules.d/A0-local.rules";
    text = ''
      SUBSYSTEM=="block", ENV{DM_UUID}=="CRYPT-*", ENV{ID_PART_TABLE_TYPE}=="", ENV{ID_FS_USAGE}=="", ENV{SYSTEMD_READY}="1"
    '';
  })
];
```

---

I do think using a file system on `cryptkey` is better, but it is admittedly a little frustrating to do. It's very convenient if you're using the contained key file to unlock another LUKS volume, because systemd has that builtin syntax for using such a file and having its file system automatically mounted and unmounted. But for something like ZFS that logic has to be manually implemented. For the record, here's how to do the exact same thing as `boot.initrd.luks.devices."final-logical".keyFile = "/keyfile:/dev/mapper/keyblk";` does for LUKS, but with `systemd-cryptsetup@final-logical.service` substituted with `zfs-import-rpool.service`:

```nix
{ utils, ... }: {
  boot.initrd.systemd = {
    mounts = [
      {
        unitConfig.DefaultDependencies = false;
        what = "/dev/mapper/keyblk";
        where = "/run/systemd/cryptsetup/keydev-final-logical";
        options = "ro";
      }
    ];
    services = {
      keydev-final-logical-unmount = {
        unitConfig.DefaultDependencies = false;
        after = [ "${utils.escapeSystemdPath "/run/systemd/cryptsetup/keydev-final-logical"}.mount" ];
        serviceConfig.ExecStart = "-${config.boot.initrd.systemd.package.mount}/bin/umount /run/systemd/cryptsetup/keydev-final-logical";
      };
      zfs-import-zpool = {
        requires = [ "${utils.escapeSystemdPath "/run/systemd/cryptsetup/keydev-foo"}.mount" ];
        after = [ "${utils.escapeSystemdPath "/run/systemd/cryptsetup/keydev-foo"}.mount" ];
        wants = [ "keydev-final-logical-unmount.service" ];
        before = [ "keydev-final-logical-unmount.service" ];
      };
    };
  };
}
```

And you'd set your ZFS key file to `/run/systemd/cryptsetup/keydev-final-logical/keyfile`.

Obviously this is a bit of a pain to implement manually, and a major pain if you don't know how. I just ran `SYSTEMD_CRYPTTAB=./crypttab systemd-cryptsetup-generator ./generator ./generator.early ./generator.late` manually to see exactly what it sets up for a `/keyfile:/dev/mapper/keyblk` key file and replicated the logic for `zfs-import-rpool.service`. I have my reservations about the specifics of how it did it, in particular I would have preferred to not have a separate `umount` service and just use the regular systemd unit stopping mechanisms, but I wanted to show *exactly* what it does.

---

All that said, I agree with @nikstur:

> You could invert the whole logic. Right now you're unlocking a LUKS2 volume for a key that you then use of your ZFS and your swap.
>
> Instead, you could store the keyfile for your swap on your root ZFS volume, e.g. at /.swap.key and then use this key from the ZFS volume for your swap.

It's much simpler to just enter the passphrase for the ZFS dataset and then let everything else decrypt from keyfiles stored there. e.g. The swap LUKS device would use `keyFile = "/sysroot/.swap.key";` (and systemd would automatically order the decryption of that LUKS device after `sysroot.mount`). This wouldn't work with hibernation, because keys / swaps need to be available for resume, which has to happen before any file systems are mounted, but thankfully ZFS already is incompatible with hibernation :P

Anyway I hope that serves as some useful information about the options.

> I feel like more people will be hit by this, because using a plain /dev/mapper/cryptkey to unlock a series of LUKS devices and ZFS pools, seems to be fairly popular,

Do you have any suggestions about what we could do about this? Ordering ZFS import services after `cryptsetup.target` by default isn't really an option because it serializes things that should not be serialized and precludes dependencies of the opposite direction.
