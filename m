From: "achimcc" <achimcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jellyfin: write <QsvDevice> instead of <OpenclDevice> for qsv
Date: Sat, 12 Sep 2026 03:29:27 +0000
Message-ID: <562462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562462
X-GitHub-Login: achimcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`services.jellyfin.hardwareAcceleration.device` is silently dropped when
`type = "qsv"`: the module writes the path into an `<OpenclDevice>` element,
which does not exist in Jellyfin's `EncodingOptions`.

Measured against the `encoding.xml` that a running Jellyfin 10.10 serialises
(element names only, values omitted):
```
… EnableVppTonemapping … HardwareAccelerationType … QsvDevice … VaapiDevice …
```
There is no `OpenclDevice`. Jellyfin discards the unknown element on
deserialisation, and `QsvDevice` stays empty.

That is not merely cosmetic. With an empty `QsvDevice`, `EncodingHelper.cs`
derives the device instead of using the configured one:
```csharp
// derive qsv from vaapi device
return GetVaapiDeviceArgs(renderNodePath, "iHD", "i915", "0x8086", null, VaapiAlias) + …

// Priority: 'renderNodePath' > 'vendorId' > 'kernelDriver'
var driverOpts = File.Exists(renderNodePath) ? renderNodePath
  : (haveVendorId ? $",vendor_id={vendorId}" : … $",kernel_driver={kernelDriver}");
```
With no path, selection falls back to `vendor_id=0x8086`. On a host with more
than one Intel GPU the card is then chosen by enumeration order rather than by
configuration, and on the `kernel_driver=i915` branch a discrete Arc card
(kernel driver `xe`) can never be selected at all.

The `vaapi` branch directly above already does the right thing with
`<VaapiDevice>`; this makes the `qsv` branch match.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] For non-Linux: Is `sandbox = true` set in `/etc/nix/nix.conf`? (not applicable)
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (no test covers this option; `OpenclDevice` has exactly one occurrence in the tree)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` — not applicable, NixOS module only
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562462
base-commit: f496248152e1ad8c61b59a6739cc499b447168e4
