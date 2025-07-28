From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xenia-canary: 0-unstable-2025-07-07 -> 0-unstable-2025-07-27
Date: Mon, 28 Jul 2025 00:33:28 +0000
Message-ID: <428823.rc2234199077@nixpkgs.nixlore.dev>
In-Reply-To: <428823.rc2233986157@nixpkgs.nixlore.dev>
References: <428823@nixpkgs.nixlore.dev> <428823.rc2233986157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428823#discussion_r2234199077
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -42,6 +42,10 @@ llvmPackages_20.stdenv.mkDerivation {
>      libuuid
>    ];
>  
> +  postPatch = ''
> +    sed -i '/cdialect("C17")/d' premake5.lua

Please use `--replace-fail` and it should be good to merge after that, assuming it builds.
