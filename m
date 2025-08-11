From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Mon, 11 Aug 2025 23:11:20 +0000
Message-ID: <432015.rc2268196745@nixpkgs.nixlore.dev>
In-Reply-To: <432015.rc2265462536@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.rc2265462536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2268196745
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
> @@ -18,41 +18,69 @@ let
> [...]
> +      hash = "sha256-PW+5w93omLYPZXjRtU4BNY2ztZ86pcjgUQZkrktMq+4=";
>      };
>    };
>  
> -  branch =
> -    versions."${if isROCm then "17" else llvmMajor}"
> -      or (throw "Incompatible LLVM version ${llvmMajor}");
> +  majorVersion = if isROCm then "21" else llvmMajor;

```
$ nix eval .#rocmPackages.llvm.llvm.version --raw
19.0.0-rocm-6.4.2
$ nix eval github:nixos/nixpkgs/nixos-25.05#rocmPackages.llvm.llvm.version --raw
18.0.0-4182046534deb851753f0d962146e5176f648893⏎
```

Maybe special handling is unneeded :thinking:
