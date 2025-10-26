From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h3, h3_3: fix build with cmake4
Date: Sun, 26 Oct 2025 12:38:50 +0000
Message-ID: <454194.rc2463774198@nixpkgs.nixlore.dev>
In-Reply-To: <454194.rc2463746604@nixpkgs.nixlore.dev>
References: <454194@nixpkgs.nixlore.dev> <454194.rc2463746604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454194#discussion_r2463774198
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
> @@ -36,6 +36,8 @@ let
>          (lib.cmakeBool "ENABLE_FORMAT" false)
>          (lib.cmakeBool "ENABLE_LINTING" false)
>          (lib.cmakeBool "BUILD_FILTERS" withFilters)
> +        # Fix the build with CMake 4.
> +        "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Good catch, thank you!
I guess what confused me with this one is that I thought that usually the underscored package names are older than the package without underscore, I applied your suggestion. Thank you!
I will check source code for all versions next time, version 4 definitely builds with cmake4.
