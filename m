From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: 0.4.5 -> 0.4.6; modernize
Date: Wed, 29 Jul 2026 23:09:21 +0000
Message-ID: <547238.rc3678638571@nixpkgs.nixlore.dev>
In-Reply-To: <547238.patch.cb99623b8f79@nixpkgs.nixlore.dev>
References: <547238@nixpkgs.nixlore.dev> <547238.patch.cb99623b8f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547238#discussion_r3678638571
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
> @@ -76,8 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    zigBuildFlags = [
> -    "--system"
> -    "${finalAttrs.deps}"
>    ]
>    ++ lib.optional withManpages "-Dman-pages"
>    ++ lib.optional xwaylandSupport "-Dxwayland";

```suggestion
++ lib.optionals withManpages [
  "-Dman-pages"
] ++ lib.optionals xwaylandSupport [
  "-Dxwayland"
];
```
nit
