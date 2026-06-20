From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix riscv64-linux build
Date: Sat, 20 Jun 2026 21:49:33 +0000
Message-ID: <533657.rc3447548252@nixpkgs.nixlore.dev>
In-Reply-To: <533657.patch.c36fae3242a2@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev> <533657.patch.c36fae3242a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657#discussion_r3447548252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -57,16 +58,16 @@ python3Packages.buildPythonApplication rec {
> [...]
>    outputs = [
>      "out"
> -    "man"
> -    "doc"
> -  ];
> +  ]
> +  ++ lib.optionals buildManpage [ "man" ]
> +  ++ [ "doc" ];

```suggestion
    "doc"
  ]
  ++ lib.optionals buildManpage [ "man" ]
```
