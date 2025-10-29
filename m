From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 4.15.0 -> 4.16.0
Date: Wed, 29 Oct 2025 19:59:09 +0000
Message-ID: <455772.rc2475189849@nixpkgs.nixlore.dev>
In-Reply-To: <455772.patch.9258dea3a9c0@nixpkgs.nixlore.dev>
References: <455772@nixpkgs.nixlore.dev> <455772.patch.9258dea3a9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455772#discussion_r2475189849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-cola/package.nix b/pkgs/by-name/gi/git-cola/package.nix
> @@ -14,32 +14,32 @@
> [...]
>      repo = "git-cola";
>      tag = "v${version}";
> -    hash = "sha256-h3W7CsdJK1hid8Nmp1bvFwiHVS4UV/gziwtyZuxSxHY=";
> +    hash = "sha256-gBqMwqmpu0+gMeffiFdwy/kBdCUQRpJr+3vzUkBCRSk=";
>    };
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt5.qtwayland ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];

```suggestion
  buildInputs = [
    qt6.qtbase
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
```
I think otherwise the wrapper fails on darwin
