From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: update to accept clr.localGpuTargets alongside clr.gpuTargets
Date: Sat, 03 Oct 2026 13:44:37 +0000
Message-ID: <569803.rc4173407886@nixpkgs.nixlore.dev>
In-Reply-To: <569803.patch.b2cafebd3f0d@nixpkgs.nixlore.dev>
References: <569803@nixpkgs.nixlore.dev> <569803.patch.b2cafebd3f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569803#discussion_r4173407886
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
> @@ -20,8 +20,8 @@
>    filecheck,
>    buildPackages,
>    rocmPackages ? { },
> -  rocmGpuTargets ? lib.optionalString (rocmPackages ? clr.gpuTargets) (
> -    builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets
> +  rocmGpuTargets ? builtins.concatStringsSep ";" (
> +    rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets or [ ]

`or` will safely ignore paths that don't exist regardless of depth. The `[ ]` at the end guarantees the `lib.optionalString` case where `clr.gpuTargets` is not present results in an empty string `""`.
```shell
nix-repl> a = { b = {}; }

nix-repl> a.b.c or a.c.d or a.c or []
[ ]
```
