From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Tue, 10 Mar 2026 12:00:57 +0000
Message-ID: <493084.rc2911262657@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#discussion_r2911262657
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/rustc-target-specs/powerpc64-unknown-linux-gnuabielfv2/powerpc64-unknown-linux-gnu.json b/lib/systems/rustc-target-specs/powerpc64-unknown-linux-gnuabielfv2/powerpc64-unknown-linux-gnu.json
> @@ -0,0 +1,48 @@
> +{
> +  "abi": "elfv2",
> +  "arch": "powerpc64",
> +  "cpu": "ppc64",
> +  "crt-objects-fallback": "false",
> +  "crt-static-respected": true,
> +  "data-layout": "E-m:e-Fi64-i64:64-i128:128-n32:64-S128-v256:256:256-v512:512:512",

Not sure if this is *actually* correct, but it is what Rust says it should be?

Going through [LLVM's `computePowerDataLayout` function](https://github.com/llvm/llvm-project/blob/73a05f6e45f43f734d875827e01a2dd05add22e5/llvm/lib/TargetParser/TargetDataLayout.cpp#L228-L238), I *think* this should have `Fn32` instead of `Fi64` because this *should* be ELFv2, but it seems to not take that branch there. Maybe it doesn't get the `abi` / `llvm-abiname` override?

```
powerpc64-unknown-linux-gnuabielfv2-rustc> error: data-layout for target `powerpc64-unknown-linux-gnu-5765854751322394187`, `E-m:e-Fn32-i64:64-i128:128-n32:64-S128-v256:256:256-v512:512:512`, differs from LLVM target's `powerpc64-unknown-linux-gnu` default layout, `E-m:e-Fi64-i64:64-i128:128-n32:64-S128-v256:256:256-v512:512:512`
```

Result says it's `ELF 64-bit MSB pie executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), [...], for GNU/Linux 3.10.0` and runs on my machine though, so… ¯\\\_(ツ)\_/¯
