From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 09:10:54 +0000
Message-ID: <567075.rc4110833887@nixpkgs.nixlore.dev>
In-Reply-To: <567075.patch.004334035041@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev> <567075.patch.004334035041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#discussion_r4110833887
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
> @@ -314,7 +314,10 @@ overrideLlvmPackagesRocm (s: {
>          hash = "sha256-6Pj3pRESaho60YhXWwaQxEKteSuziZseeT4FbZqZANk=";
>        })
>      ]
> -    ++ old.patches
> +    # patch requires llvm > 22.1.0, introduced in https://github.com/NixOS/nixpkgs/pull/564039 against llvm 22.1.8
> +    ++ (lib.filter (
> +      p: !(lib.hasSuffix "backport-minimal-arm64e_x1-support.patch" (baseNameOf (toString p)))
> +    ) old.patches)

iirc filter on it like this breaks with ca drvs.
