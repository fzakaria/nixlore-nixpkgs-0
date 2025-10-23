From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] aspell: Move to by-name, refactor, add withDicts helper
Date: Thu, 23 Oct 2025 12:23:56 +0000
Message-ID: <444755.rc2454947422@nixpkgs.nixlore.dev>
In-Reply-To: <444755.patch.e7ac53f0c282@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev> <444755.patch.e7ac53f0c282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755#discussion_r2454947422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aspell/package.nix b/pkgs/by-name/as/aspell/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    # fix gcc-15 / clang-19 build. can remove on next update
> +    (fetchpatch {
> +      name = "fix-gcc-15-build.patch";
> +      url = "https://github.com/GNUAspell/aspell/commit/ee6cbb12ff36a1e6618d7388a78dd4e0a2b44041.patch";
> +      hash = "sha256-rW1FcfARdtT4wX+zGd2x/1K8zRp9JZhdR/zRd8RwPZA=";
> +    })
> +  ]
> +  ++ lib.optional searchNixProfiles ./data-dirs-from-nix-profiles.patch;

```suggestion
    ./data-dirs-from-nix-profiles.patch
  ];
```
