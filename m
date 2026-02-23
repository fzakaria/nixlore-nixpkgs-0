From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: does not support power
Date: Mon, 23 Feb 2026 13:06:36 +0000
Message-ID: <475123.rc2840772761@nixpkgs.nixlore.dev>
In-Reply-To: <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev> <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123#discussion_r2840772761
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
> @@ -68,18 +68,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
> +        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/v1.3/webrtc/rtc_base/system/arch.h
>          (
>            lib.platforms.arm
>            ++ lib.platforms.aarch64
>            ++ lib.platforms.loongarch64
>            ++ lib.platforms.mips
> -          ++ lib.platforms.power

Just the removal here is enough for declaring POWER unsupported, `badPlatforms` just subtracts entries from `platforms`.

```
nix-repl> webrtc-audio-processing_1.meta.platforms
[
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "aarch64-darwin"
  "aarch64-linux"
  "aarch64-windows"
  "loongarch64-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "riscv32-linux"
  "riscv64-linux"
  "x86_64-darwin"
  "i686-linux"
  "x86_64-linux"
  "x86_64-windows"
  "i686-windows"
]

nix-repl> lib.meta.availableOn pkgsCross.powernv.stdenv.hostPlatform webrtc-audio-processing_1                  
false
```

(`badPlatforms = lib.platforms.bigEndian` is still needed because 1.x only supported LE, and i.e. `lib.platforms.mips` includes BE variants.)
