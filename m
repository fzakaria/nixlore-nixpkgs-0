From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Mon, 11 Aug 2025 23:30:46 +0000
Message-ID: <432015.rc2268225360@nixpkgs.nixlore.dev>
In-Reply-To: <432015.rc2265462536@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.rc2265462536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2268225360
X-GitHub-Login: kilyanni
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

Looked into where this came from, it dates back to https://github.com/NixOS/nixpkgs/commit/8be466f7444daaef4d308a46dae2671c006a9cdb, where it was

```
nix eval .#llvmPackages_rocm.llvm.version --raw
5.4.0
```

I agree, this is probably not needed anymore
