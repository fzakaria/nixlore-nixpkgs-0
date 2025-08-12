From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 15:13:41 +0000
Message-ID: <427944.rc2270228274@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2269590074@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2269590074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2270228274
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -188,10 +197,24 @@ in
> [...]
> +        relative = "llvm";
> +      })
> +      ./perf-increase-namestring-size.patch
> +      # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
> +      # it was reverted as it's a pessimization for non-GPU archs, but this compiler
> +      # is used mostly for amdgpu
> +    ];
> +    doCheck = false;

Backporting https://github.com/llvm/llvm-project/issues/100791 to allow turning tests back on
