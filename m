From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Sun, 10 Aug 2025 22:07:04 +0000
Message-ID: <432015.rc2265462536@nixpkgs.nixlore.dev>
In-Reply-To: <432015.patch.9eaf6ae3682c@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.patch.9eaf6ae3682c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2265462536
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

That was supposed to be `if isROCm then "17" else ...`, oops ^^'

@LunNova what do you think about making this `if isROCm then (if lib.versionAtLeast "6.4.2" then "19" else "18") else ...`?
