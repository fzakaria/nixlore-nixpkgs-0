From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: add riscv64-linux support
Date: Mon, 31 Aug 2026 09:40:30 +0000
Message-ID: <550010.rc3893313718@nixpkgs.nixlore.dev>
In-Reply-To: <550010.rc3891397771@nixpkgs.nixlore.dev>
References: <550010@nixpkgs.nixlore.dev> <550010.rc3891397771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550010#discussion_r3893313718
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -117,7 +121,8 @@ let
>          "x86_64-cygwin"
>          "x86_64-linux"
>          "x86_64-windows"
> -      ],
> +      ]
> +      ++ (if extraNativePlatformJars != null then [ "riscv64-linux" ] else [ ]),

Hi,

That would be technically feasible.
However, I would prefer it to be handled in a dedicated PR and merged as-is to avoid excessive, unnecessary rebuilds.
In any case, it is mandatory for riscv64, though we could certainly generalize it.

Best Regards
