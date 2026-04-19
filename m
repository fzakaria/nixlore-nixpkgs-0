From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: Build from source
Date: Sun, 19 Apr 2026 17:46:39 +0000
Message-ID: <470804.rc3107248900@nixpkgs.nixlore.dev>
In-Reply-To: <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
References: <470804@nixpkgs.nixlore.dev> <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470804#discussion_r3107248900
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
> @@ -1,28 +1,50 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # xcbuild routes image.png resources through CopyPNGFile, which requires the
> +    # Apple-only copypng tool that is unavailable in the nixpkgs toolchain.
> +    # Treat these PNGs as generic files so xcbuild copies them directly.
> +    substituteInPlace Caffeine.xcodeproj/project.pbxproj \
> +      --replace-fail "lastKnownFileType = image.png;" "lastKnownFileType = file;"

```suggestion
  # xcbuild routes image.png resources through CopyPNGFile, which requires the
  # Apple-only copypng tool that is unavailable in the nixpkgs toolchain.
  # Treat these PNGs as generic files so xcbuild copies them directly.
  postPatch = ''
    substituteInPlace Caffeine.xcodeproj/project.pbxproj \
      --replace-fail \
        "lastKnownFileType = image.png;" \
        "lastKnownFileType = file;"
```
Nit.
