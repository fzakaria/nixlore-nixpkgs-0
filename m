From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Wed, 17 Dec 2025 14:25:50 +0000
Message-ID: <449089.rc2627280371@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.dacad2e9187b@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.dacad2e9187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2627280371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    substituteInPlace executable/CMakeLists.txt \
> +      --replace-fail "FetchContent_MakeAvailable(CLI11)" "find_package(CLI11 CONFIG REQUIRED)"
> +    substituteInPlace include/crystal/crystal/miller/MillerGenerationFactory.h \
> +      --replace-fail "namespace ausaxs::settings::crystal {enum class MillerGenerationChoice;}" '#include "../core/settings/CrystalSettings.h"'
> +    patch -p1 -d elements < ${./elements-cmake-no-fetchcontent.patch}
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "-mavx" "${
> +        if (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux) then "-msse3" else ""

nit: we could use lib.optionalString here
