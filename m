From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: enable on all Unix platforms
Date: Tue, 30 Jun 2026 09:26:22 +0000
Message-ID: <536759.c4841848091@nixpkgs.nixlore.dev>
In-Reply-To: <536759@nixpkgs.nixlore.dev>
References: <536759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536759#issuecomment-4841848091
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not exactly sure how, but it seems this commit removed `aarch64-darwin` (or any other darwin platform) from the list of platforms podman builds on:
> 
> ```
>        error: Refusing to evaluate package 'podman-5.8.4' in /nix/store/gv5yl4a5a02vd286nahimzhkxmvmdygn-source/pkgs/by-name/po/podman/package.nix:197 because it is not available on the requested hostPlatform:
>          hostPlatform.system = "aarch64-darwin"
>          package.meta.platforms = [
>            "aarch64-linux"
>            "arc-linux"
>            "armv5tel-linux"
>            "armv6l-linux"
>            "armv7a-linux"
>            "armv7l-linux"
>            "i686-linux"
>            "loongarch64-linux"
>            "m68k-linux"
>            "sh4-linux"
>            "microblaze-linux"
>            "microblazeel-linux"
>            "mips-linux"
>            "mips64-linux"
>            "mips64el-linux"
>            "mipsel-linux"
>            "powerpc-linux"
>            "powerpc64-linux"
>            "powerpc64le-linux"
>            "riscv32-linux"
>            "riscv64-linux"
>            "s390-linux"
>            "s390x-linux"
>            "x86_64-linux"
>          ]
>          package.meta.badPlatforms = [ ]
> ```

This PR should actually fix it, the problematic commit is https://github.com/NixOS/nixpkgs/pull/536067/commits/ebd782baf852fa9223ad5aabd04e9071edd7c9fd from https://github.com/NixOS/nixpkgs/pull/536067

You should be able to either roll back the nixpkgs pin temporarily to fix this or pull in podman from latest `master`, because it does not seem like this change has propagated to `nixpkgs-unstable` yet
