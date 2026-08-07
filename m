From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 07 Aug 2026 09:18:41 +0000
Message-ID: <539937.rc3734736775@nixpkgs.nixlore.dev>
In-Reply-To: <539937.r4828124254@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.r4828124254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3734736775
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -326,11 +326,13 @@ pipe
> [...]
> -      ];
> +      configurePlatforms =
> +        lib.optional (!(targetPlatform.isDarwin && targetPlatform.isAarch64 && langAda))
> +          [
> +            "build"
> +            "host"
> +            "target"
> +          ];

I think this is incorrect, and should be `lib.optionals`.  Right now, if the conditional evaluates to true, `configurePlatforms` will be set to a nested list: `[ [ "build" "host" "target" ] ]` rather than `[ "build" "host" "target" ]`.
