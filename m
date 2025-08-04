From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 04 Aug 2025 15:25:24 +0000
Message-ID: <428283.rc2251832214@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2251832214
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -1,98 +1,82 @@
> [...]
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux) [ copyDesktopItems ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.autoSignDarwinBinariesHook ];
>  
> -  nativeBuildInputs =
> -    lib.optionals (stdenv.hostPlatform.isLinux) [ copyDesktopItems ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

```suggestion
  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
```
Why did you remove `env.`?
