From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:05:37 +0000
Message-ID: <461699.rc2988883538@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.7d56ea6b754c@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.7d56ea6b754c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988883538
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/dda/stable.nix b/pkgs/games/cataclysm-dda/dda/stable.nix
> @@ -0,0 +1,45 @@
> [...]
> +    (fetchpatch {
> +      name = "fix-flatbuffers-with-gcc14";
> +      url = "https://github.com/CleverRaven/Cataclysm-DDA/commit/1400b1018ff37196bd24ba4365bd50beb571ac14.patch";
> +      hash = "sha256-H0jct6lSQxu48eOZ4f8HICxo89qX49Ksw+Xwwtp7iFM=";
> +    })
> +    # Unconditionally look for translation files in $out/share/locale
> +    ./locale-path.patch
> +  ];

I'd be in favour of integrating https://github.com/NixOS/nixpkgs/pull/499867 here, since the build like this segfaults on boot somewhere between 25.11 and unstable... (cc @skyethepinkcat @DeeUnderscore for testing)


```suggestion
  version = "0.H-2025-07-10-0402";
  src = pkgs.fetchFromGitHub {
    owner = "CleverRaven";
    repo = "Cataclysm-DDA";
    tag = "cdda-${finalAttrs.version}";
    hash = "sha256-r4cl8cij68WmQRfg+DHQIeDBIwhgwSre6kAUYZaCPR8=n";
  };

  patches = [
    # Unconditionally look for translation files in $out/share/locale
    ./locale-path.patch
  ];
```
