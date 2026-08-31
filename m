From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: add riscv64-linux support
Date: Mon, 31 Aug 2026 02:52:20 +0000
Message-ID: <550010.rc3891397771@nixpkgs.nixlore.dev>
In-Reply-To: <550010.patch.8434177859fd@nixpkgs.nixlore.dev>
References: <550010@nixpkgs.nixlore.dev> <550010.patch.8434177859fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550010#discussion_r3891397771
X-GitHub-Login: tomodachi94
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

Food for thought: I wonder if we can use our `gradle-native-platform` package for all platforms?
