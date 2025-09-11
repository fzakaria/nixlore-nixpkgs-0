From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 22:40:06 +0000
Message-ID: <440251.rc2342483176@nixpkgs.nixlore.dev>
In-Reply-To: <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342483176
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -166,8 +282,63 @@ in
> [...]
> +                if [ "$oldHash" != "$newHash" ]; then
> +                  echo "TPM udev rules changed, triggering udev"
> +                  for i in $(seq 0 9); do
> +                    if [ -e /dev/tpm$i ]; then
> +                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpm$i --action=change
> +                      ${config.systemd.package}/bin/udevadm trigger --name-match=tpmrm$i --action=change
> +                    fi
> +                  done

This is pretty gross assumption about the names and locations in `/dev`. How about this?
```
declare -A devmap
# Build map: "major:minor" -> device node
while IFS= read -r devnode; do
    if [ -c "$devnode" ]; then
        read majhex minhex < <(stat -c '%t %T' "$devnode")
        key="$((0x$majhex)):$((0x$minhex))"
        devmap["$key"]="$devnode"
    fi
done < <(find /dev -type c)

# Function to trigger given a sysfs device
udev_trigger_by_sysdev() {
    sysdev="$1"
    [ -e "$sysdev/dev" ] || return
    key=$(<"$sysdev/dev")
    devnode="${devmap[$key]}"
    if [ -n "$devnode" ]; then
        ${config.systemd.package}/bin/udevadm trigger --name-match="$(basename $devnode")" --action=change
    fi
}

# Loop over TPM and TPM resource manager devices
for sysdev in /sys/class/tpm/tpm* /sys/class/tpmrm/tpmrm*; do
    udev_trigger_by_sysdev "$sysdev"
done
```
this does encode that it's going to be a character device (not a block device) but that seems fine.
