From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Mon, 16 Mar 2026 15:23:16 +0000
Message-ID: <493084.rc2941081016@nixpkgs.nixlore.dev>
In-Reply-To: <493084.rc2911262657@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev> <493084.rc2911262657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#discussion_r2941081016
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

Our `llvm` default points to `llvm_21`, and our `rustc` build uses `llvm`. Guess this'll have to stay like this until we bump `llvm` to `llvm_22`.
