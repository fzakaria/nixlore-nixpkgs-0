From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 26 Feb 2026 21:22:52 +0000
Message-ID: <489526.rc2861352188@nixpkgs.nixlore.dev>
In-Reply-To: <489526.patch.5898d99924c1@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.patch.5898d99924c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2861352188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +        llvmPackages.clang-unwrapped
> +        llvmPackages.llvm
> +        llvmPackages.lld
> +      ];
> +      postBuild =
> +        if (!stdenv.targetPlatform.isDarwin) then
> +          ''
> +            dir="$out/lib/clang/${lib.versions.major llvmPackages.clang.version}/lib/${stdenv.targetPlatform.config}/"

I would switch that condition to remove the not
