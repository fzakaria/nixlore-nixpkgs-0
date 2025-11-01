From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 16:30:23 +0000
Message-ID: <455919.rc2483787044@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483787044
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -36,23 +48,21 @@ stdenv.mkDerivation rec {
> [...]
>      libX11
>      libXcursor
>      libXext
>      libXinerama
>      libXrandr
> -  ];
> +  ]
> +  ++ optional buildLV2 [ lv2 ];

Your code adds a list of a list, and using `optional*s*` is more correct.

```suggestion
  ++ optionals buildLV2 [ lv2 ];
```
