From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Sat, 18 Jul 2026 17:01:48 +0000
Message-ID: <543118.rc3608793377@nixpkgs.nixlore.dev>
In-Reply-To: <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3608793377
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_SKIP_RPATH=ON"
> +    "-DFETCHCONTENT_SOURCE_DIR_LIBDWARF=${libdwarf-lite-src}"
> +    "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
> +    (lib.cmakeBool "jank_unity_build" true)
> +    (lib.cmakeBool "jank_test" finalAttrs.doCheck)
> +    (lib.cmakeBool "jank_force_phase_2" true)

This phase 2 force should only be needed if we're not using `CMAKE_BUILD_TYPE=Release`. If we're not doing that, are we passing passing `-O2 -DNDEBUG` somewhere?
