From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 16:09:00 +0000
Message-ID: <470035.rc2737381005@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2735213677@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2735213677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2737381005
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,331 @@
> [...]
> +    spirv-tools
> +    libxml2
> +    hwloc
> +    emhash
> +    parallel-hashmap
> +    pkgsStatic.zstd
> +  ]
> +  ++ unified-runtime.buildInputs;

`unified-runtime` is a bit of a pseudo-package; it's somewhat independent but not really.
Their LLVM CMake doesn't allow linking to an externally built UR, instead it's built in-tree
(which is why `unified-runtime.cmakeFlags` also gets appended for example).

The reason I gave it a separate derivation is mostly for separation of concerns,
as most of the GPU-driver related code is in there, which is whats most likely to break
during any updates (both to Intel LLVM and driver packaging).

I'm not sure if there's any external users of UR at the moment
