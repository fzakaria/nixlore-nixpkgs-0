From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix rustc target custom JSON madness
Date: Wed, 13 Aug 2025 07:44:52 +0000
Message-ID: <433135.c3182579192@nixpkgs.nixlore.dev>
In-Reply-To: <433135@nixpkgs.nixlore.dev>
References: <433135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433135#issuecomment-3182579192
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested compiling `bonk` and `pkgsBuildBuild.bonk` on this config
```
(import ./. {
  system = "x86_64-linux";

  crossSystem = {
    config = "mips64el-unknown-linux-gnuabi64";
    linux-kernel = {
      name = "lemote2f";
      target = "vmlinuz";
      baseConfig = "lemote2f_defconfig";
      autoModules = false;
    };
    gcc = {
      arch = "mips3";
      float = "hard";
      abi = "64";
    };
    rust = {
      platform = builtins.fromJSON (builtins.readFile "${./rust}/mips64el_mips3-unknown-linux-gnuabi64.json");
      rustcTargetSpec = "${./rust}/mips64el_mips3-unknown-linux-gnuabi64.json";
      # cargoShortTarget = "mips64el_mips3-unknown-linux-gnuabi64";
      rustcTarget = "mips64el_mips3-unknown-linux-gnuabi64";
    };
  };
})
```
with `rust/mips64el_mips3-unknown-linux-gnuabi64.json` being "just" the default rust mips64el thing but with mips64r2 replaced with mips3:
```
{
  "abi": "abi64",
  "arch": "mips64",
  "cpu": "mips3",
  "crt-objects-fallback": "false",
  "crt-static-respected": true,
  "data-layout": "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128",
  "dynamic-linking": true,
  "env": "gnu",
  "features": "+mips3,+xgot",
  "has-rpath": true,
  "has-thread-local": true,
  "linker-flavor": "gnu-cc",
  "llvm-abiname": "n64",
  "llvm-target": "mips64el-unknown-linux-gnuabi64",
  "max-atomic-width": 64,
  "metadata": {
    "description": "MIPS64 (MIPS3) Linux, N64 ABI (kernel 4.4, glibc 2.23)",
    "host_tools": true,
    "std": true,
    "tier": 3
  },
  "os": "linux",
  "position-independent-executables": true,
  "relro-level": "full",
  "supported-split-debuginfo": [
    "packed",
    "unpacked",
    "off"
  ],
  "target-family": [
    "unix"
  ],
  "target-mcount": "_mcount",
  "target-pointer-width": "64"
}
```
To test that this is definitely mips3 (or at least, not mips64r2):
```console
$ qemu-mips64el -cpu Loongson-2F result/bin/bonk
```
---

Now without the bizarre basename hack in `crossSystem.config` and just doing the documented
```
    rust = {
      platform = builtins.fromJSON (builtins.readFile "${./rust}/mips64el_mips3-unknown-linux-gnuabi64.json");
      rustcTarget = "mips64el_mips3-unknown-linux-gnuabi64";
    };
```
I get this error while compiling the fastCross rustc:
```
error occurred in cc-rs: target `5qiqhay6jpxpba0byyalp1jmcl7k9g2n-mips64el_mips3-unknown-linux-gnuabi64` had an unknown architecture
```
Which ... suggests that maybe custom target JSON hasn't worked at all, at least recently? That's odd...

Granted, `mips64el_mips3` only *happens* to work with `arch.starts_with("mips64")`...
