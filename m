From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Wed, 08 Oct 2025 14:22:19 +0000
Message-ID: <435899.rc2414042130@nixpkgs.nixlore.dev>
In-Reply-To: <435899.patch.633c317b1305@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev> <435899.patch.633c317b1305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#discussion_r2414042130
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -137,7 +142,10 @@ stdenv.mkDerivation (finalAttrs: {
>      python3.pkgs.immutabledict
>      python3.pkgs.numpy
>      python3.pkgs.pandas
> -  ];
> +  ]
> +  # Needed for downstream cmake consumers to not need to set SCIP_ROOT explicitly
> +  ++ lib.optional withScip scipopt-scip;

```suggestion
  ++ lib.optionals withScip [
    scipopt-scip
  ];
```
