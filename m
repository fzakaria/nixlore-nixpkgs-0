From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: disable zerocallusedregs on loongarch64/riscv64
Date: Tue, 09 Sep 2025 12:58:13 +0000
Message-ID: <441249.rc2333485966@nixpkgs.nixlore.dev>
In-Reply-To: <441249.rc2333249621@nixpkgs.nixlore.dev>
References: <441249@nixpkgs.nixlore.dev> <441249.rc2333249621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441249#discussion_r2333485966
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -23,6 +23,13 @@ let
>      || (if targets == [ ] then stdenv.hostPlatform.isx86_64 else (builtins.elem "x86_64" targets))
>      || enableAll;
>  
> +  missingZerocallusedregs =
> +    (
> +      if targets == [ ] then stdenv.hostPlatform.isLoongArch64 else (builtins.elem "loongarch64" targets)
> +    )
> +    || (if targets == [ ] then stdenv.hostPlatform.isRiscV64 else (builtins.elem "riscv64" targets))

No that's not I meant. This could be:

```
missingZerocallusedregs =
    (
      if targets == [ ] then stdenv.hostPlatform.isLoongArch64 || stdenv.hostPlatform.isRiscV64 else (builtins.elem "loongarch64" targets) || (builtins.elem "riscv64" targets)
);
```
