From: "rosebeats" <rosebeats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-generate-config: Generated hardware config fails to find LUKS device with LVM nested inside
Date: Fri, 13 Feb 2026 15:52:13 +0000
Message-ID: <490144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490144
X-GitHub-Login: rosebeats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If you create a lvm filesystem within a LUKS encrypted partition, then you need the following config line to decrypt the partition and boot properly:
boot.initrd.luks.devices.<virtual device name>.device = <device name>;

nixos-generate-config does not automatically add this line like it would if you added an ext4 partition inside the luks device.

### Steps to reproduce

Create a LUKS partition:

1. `sudo cryptsetup luksFormat /dev/nvme0n1p3`
2. `sudo cryptsetup luksOpen /dev/nvme0n1p3 cryptdevice`

Create the LVM partitions inside:

1. `sudo pvcreate /dev/mapper/cryptdevice`
2. `sudo vgcreate vol /dev/mapper/cryptdevice`
3. `sudo lvcreate -l 100%FREE -n filesystem vol`
4. `sudo mkfs -t ext4 /dev/vol/filesystem`
5. `sudo mount /dev/vol/filesystem /mnt`

Run nixos-generate-config:
`nixos-generate-config --dir ~/nix-config`

Note that in hardware-configuration.nix, there is no line added to decrypt the LUKS device

### Expected behaviour

A line should be added to decrypt the LUKS device

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The cause is that the script only checks if the immediate mounted device is mounted within a LUKS partition. If the LUKS partition is further up in the chain, it fails to find the LUKS device.
```
    # If this filesystem is on a LUKS device, then add a
    # boot.initrd.luks.devices entry.
    if (-e $device) {
        my $deviceName = basename(abs_path($device));
        my $dmUuid = read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet');
        if ($dmUuid =~ /^CRYPT-LUKS/)
        {
            my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
            if (scalar @slaves == 1) {
                my $slave = "/dev/" . basename($slaves[0]);
                if (-e $slave) {
                    my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
                    chomp $dmName;
                    # Ensure to add an entry only once
                    my $luksDevice = "  boot.initrd.luks.devices.\"$dmName\".device";
                    if ($fileSystems !~ /^\Q$luksDevice\E/m) {
                        $fileSystems .= "$luksDevice = \"${\(findStableDevPath $slave)}\";\n\n";
                    }
                }
            }
        }
        if (-e "/sys/class/block/$deviceName/md/uuid") {
            $useSwraid = 1;
        }
    }
```
I have a pull request that I'm about to submit after I create this issue. I could not find an existing issue describing the same problem (there were several that seemed related but were actually about nix itself failing to boot with the proper config rather than the generated config being wrong), but if there is one, this should be marked as a duplicate. This looks very similar to #432258, but that looks to be the exact opposite problem: a LUKS encrypted partition within an LVM volume

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

Couldn't figure out who are the maintainers are. I looked in tools.nix, but it doesn't have a maintainers list. Not sure if I should be looking elsewhere.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490144
