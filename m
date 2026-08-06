From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Thu, 06 Aug 2026 01:13:15 +0000
Message-ID: <546157.c5199263362@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5199263362
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting [Elvish](https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188368127):

> Again, we should really just build all the module packages and literally check their output files to figure out which ones are broken. That should be very trivial and will comprehensively identify the problem packages without any ambiguity.

I had a look at `linuxPackages.*`.
The following use CRC64: acer-wmi-battery, chipsec (broken), ena, openafs_1_8, openafs, rr-zen_workaround, r8168, rtw88, sysdig
Details
There's some failures (mostly removed packages). nvidia_x11_legacy470 may have to be inspected manually. There may be kernel modules elsewhere in nixpkgs, I didn't look for that.
```nushell
#!/usr/bin/env nu
let grp = "nixpkgs#legacyPackages.x86_64-linux.linuxPackages"
let keys = nix eval $grp --apply builtins.attrNames --json | from json

$keys | par-each {|k|
  mut res = {key: $k}
  let eval = with-env {
    NIXPKGS_ALLOW_UNFREE: 1,
    NIXPKGS_ALLOW_INSECURE: 1,
  } { nix eval --impure $"($grp).($k).drvPath" --raw | complete }
  $res = $res | insert eval $eval
  if $eval.exit_code == 0 {
    let build = nix build ($eval.stdout)^out -o bld-($k) | complete
    $res = $res | insert build $build
    if $build.exit_code == 0 {
      $res = $res | insert mods (glob bld-($k)/**/*.ko*)
      if ($"bld-($k)/lib/modules" | path exists) {
        let check = glob bld-($k)/**/*.ko.xz |  | each { {
          name: ($in | path relative-to (pwd)),
          ok: (xz --robot --list --verbose --verbose $in
            | lines | where $it =~ ^block | get 0
            | "CRC32" in $in and "1MiB" in $in
          ) }}
          $res = $res | merge {
            check: $check,
            verdict: (match ($check | all { get ok }) {
              true => "all good",
              false => "some bad"
            })
          }
      } else {
        $res = $res | insert verdict "no kernel module dir"
      }
    } else {
      $res = $res | insert verdict "build failure"
    }
  } else {
    if $eval.stderr =~ "broken: This package is broken" {
      $res = $res | insert verdict "eval failure (marked broken)"
    } else if $eval.stderr =~ "has been removed" {
      $res = $res | insert verdict "eval failure (removed)"
    } else {
      $res = $res | insert verdict "eval failure"
    }
  }
  $res | save $"res-($k).json" -f
  $res
} | save res.json -f
```
Result: [res.json](https://github.com/user-attachments/files/30767500/res.json)

|           verdict            | count |
|------------------------------|-------|
| all good                     |    93 |
| no kernel module dir         |    32 |
| eval failure (marked broken) |    25 |
| eval failure                 |    22 |
| eval failure (removed)       |     8 |
| some bad                     |     8 |
| build failure                |     4 |

Additionally, there's a bunch of kernel modules that don't use compression: asus-ec-sensors, bbswitch, akvcam, lkrg, acpi_call, ch9344, hid-ite8291r3, ddcci-driver, gcadapter-oc-kmod, lenovo-legion-module, ajantv2, it87, kvmfr, hpuefi-mod, evdi, framework-laptop-kmod, liquidtux, nullfsvfs, nullfs, netatop, nxp-pn5xx, openrazer, hid-fanatecff, r8125, qc71_laptop, rtl8189es, tp_smapi, ryzen-smu, rtl8189fs, sheep-net, rtl8188eus-aircrack, rtl8821cu, shufflecake, system76-acpi, rtl88x2bu, vmware, tsme-test, xpad-noone, veikk-linux-driver, system76-io, system76, zenpower, vendor-reset, broadcom_sta
Might be worth a look as well.

> Well, presumably the fact that going forward such modules will simply not work. It would be hard for someone to contribute a broken module thinking it's working when in fact they could not have observed it working :P

There is  the slim(?) possibility of currently working modules outside of nixpkgs or somebody fixing a broken module on a 5.* kernel, I think? iam-TJ's script takes a minute and  bit to run though, so that would require some care.

[Edit:] Manually inspected broken builds, added chipsec.
