From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-03-15
Date: Sun, 29 Mar 2026 08:00:20 +0000
Message-ID: <504411.rc3005861982@nixpkgs.nixlore.dev>
In-Reply-To: <504411.rc3005267381@nixpkgs.nixlore.dev>
References: <504411@nixpkgs.nixlore.dev> <504411.rc3005267381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504411#discussion_r3005861982
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -2,26 +2,52 @@
> [...]
> +      url = "https://github.com/holo-routing/holo-cli/commit/8e282c056f7d3cc00c1f1b544659f94c150e72e9.patch?full_index=1";
> +      hash = "sha256-/Gw4ilFjfsMNS4em21Lkf4OmyjU0xHAKfmAXS6i320E=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-77aUfXcnVQLVEKQuUdBZ4k5/3rOoe9PvGC0AlJS0UJc=";
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

What would be the benefit of doing that?
Do you mean a `patches/cargoPatches` with lib.optionals on darwin instead of postPatch and patch -p1? Or in the patch itself for build.rs check if darwin?

Also not clear what you mean by using pkg-config easily. https://github.com/CESNET/libyang/blob/3d07c3a71534a580c3960907da17568eff7e5c64/CMakeModules/FindPCRE2.cmake#L9 looking at that, this patch does the job.
