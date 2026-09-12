From: "dump247" <dump247@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wireless: hardened wpa_supplicant fails permanently when /dev/rfkill does not exist yet at start
Date: Sat, 12 Sep 2026 17:26:06 +0000
Message-ID: <562647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562647
X-GitHub-Login: dump247
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`networking.wireless` builds a hardened `wpa_supplicant.service` whose namespace includes a bind mount of `/dev/rfkill` (`nixos/modules/services/networking/wpa_supplicant.nix`, added by #427528):

```nix
BindPaths = [
  "/etc/wpa_supplicant"
  "/run/wpa_supplicant"
  "/proc/sys/net"
  "/dev/rfkill"
];
DeviceAllow = "/dev/rfkill rw";
```

`enableHardening` defaults to `true`, so this is the default configuration.

On the NixOS kernel, `rfkill` is a loadable module rather than builtin, and `cfg80211` is what pulls it in:

```
$ modinfo rfkill | grep ^filename
filename: .../kernel/6.18.49/kernel/net/rfkill/rfkill.ko.xz
$ modinfo cfg80211 | grep ^depends
depends: rfkill
$ lsmod | grep ^rfkill
rfkill  40960  6  bluetooth,cfg80211
```

So where the only rfkill user is Wi-Fi, `/dev/rfkill` does not exist until the wireless driver probes. Nothing in the unit waits for that. It is `wantedBy = [ "multi-user.target" ]`, and `after`/`requires` name a device unit only when an interface is configured by name — with the default `autoDetectInterfaces` there is no such dependency.

Two properties of the unit make a lost race permanent rather than transient:

1. The module's own handling for a radio that is not up yet — the `echo "Waiting for wireless interfaces"` / `udevadm monitor -s net/wlan` loop — lives in `script`, i.e. `ExecStart`. A namespace that cannot be constructed fails the unit before `ExecStart` is reached, so that wait never runs.
2. The unit sets no `Restart=`, which `systemctl show` confirms on a system running the module's defaults:

   ```
   $ systemctl show wpa_supplicant.service -p Restart
   Restart=no
   ```

### Observed

On a Raspberry Pi 3B (`sd-image-aarch64`, `brcmfmac` over SDIO), `wpa_supplicant.service` was in a failed state on every boot and the machine stayed off the network until the unit was restarted by hand. Setting `boot.kernelModules = [ "rfkill" ]` and `Restart=always` resolved it.

I cannot quote the exact systemd error. The journal no longer retains the early-boot entries from the affected boots, so the original message is gone.

### Inferred, not directly captured

The specific mechanism below is deduced from systemd's documented behavior for a `BindPaths=` source that does not exist, and from the ordering of namespace setup relative to `ExecStart`. It matches the symptom and the fix, but I did not capture the failure message that would prove it:

> a missing `/dev/rfkill` makes systemd fail the unit during namespace setup, before `ExecStart`, producing a start failure rather than the in-script wait.

If maintainers would rather see that confirmed before acting, I can arrange a boot with the workaround removed and persistent journaling in place.

### Timing

Kernel timestamps from `dmesg` compared against `ExecMainStartTimestampMonotonic` for the unit, on two different pieces of hardware:

| Hardware | `cfg80211` loaded | `wpa_supplicant` started | margin |
|---|---|---|---|
| Raspberry Pi 3B, `brcmfmac` over SDIO | 38.99s | 40.36s | 1.37s |
| x86_64, `rtw89` PCIe | 6.20s | 7.02s | 0.82s |

The Pi figure is from a boot where `rfkill` is already preloaded by the workaround, so it does not show the failing order. The point worth making is that both margins are under 1.5s. This is a race that fast hardware happens to win, not a property of one board.

### Expected behavior

A start failure whose cause is transient by nature should not be permanent. A driver that is slow to probe should leave wpa_supplicant waiting or retrying, which is what the module already attempts to do in `ExecStart`.

### Possible fixes

- **Set a restart policy.** `Restart=always` with a short `RestartSec` covers this and any other start-time race, and makes the existing `udevadm monitor` wait reachable.
- **Mark the bind mount optional.** `systemd.exec(5)` on `BindPaths=` states that a definition "may be prefixed with `-`, in which case it will be ignored when its source path does not exist or is not accessible." That prevents the start failure, but a daemon started before the radio then has no `/dev/rfkill` in its namespace at all, so on its own it trades one failure for another.
- **Order the unit after the device**, or gate it with a condition so an early start is skipped instead of failed. With no restart policy, though, a skip is just as permanent.

I have not tested the first or third of these, only the local workaround below.

### Workaround

```nix
boot.kernelModules = [ "rfkill" ];
systemd.services.wpa_supplicant.serviceConfig = {
  Restart = "always";
  RestartSec = 5;
};
```

### Notify maintainers

@rnhmjoj (author of #427528)

### Metadata

`nixos-26.05`, nixpkgs `c25784012c9982bca5b3e0de87e90bbdac8927d3`, kernel 6.18.49, aarch64-linux and x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562647
