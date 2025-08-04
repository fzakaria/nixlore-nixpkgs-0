From: "lagerstrom" <lagerstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 04 Aug 2025 19:49:02 +0000
Message-ID: <428283.rc2252435983@nixpkgs.nixlore.dev>
In-Reply-To: <428283.rc2251832214@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.rc2251832214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2252435983
X-GitHub-Login: lagerstrom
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

Great catch, it should still be there. Added `env.` back.
