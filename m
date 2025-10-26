From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h3, h3_3: fix build with cmake4
Date: Sun, 26 Oct 2025 11:31:45 +0000
Message-ID: <454194.rc2463746604@nixpkgs.nixlore.dev>
In-Reply-To: <454194.patch.06c79febc49f@nixpkgs.nixlore.dev>
References: <454194@nixpkgs.nixlore.dev> <454194.patch.06c79febc49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454194#discussion_r2463746604
X-GitHub-Login: diogotcorreia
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

Actually, I take back my review. `h3_4` is building successfully, it's only `h3_3` that's failing.

Perhaps gate this behind a version check, like I did in my (temporary) commit:
https://github.com/NixOS/nixpkgs/pull/423867/commits/e8d1806211eccefa18777b6138a1f678b0bbac52
