From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] onetbb: Fix hwloc-related tests on !isx86
Date: Wed, 08 Oct 2025 22:30:48 +0000
Message-ID: <450089.rc2415164086@nixpkgs.nixlore.dev>
In-Reply-To: <450089.patch.2834cb85802f@nixpkgs.nixlore.dev>
References: <450089@nixpkgs.nixlore.dev> <450089.patch.2834cb85802f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450089#discussion_r2415164086
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
> @@ -74,12 +74,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    lib.optionalString stdenv.hostPlatform.isMusl ''
> +      substituteInPlace test/CMakeLists.txt \
> +        --replace-fail 'tbb_add_test(SUBDIR conformance NAME conformance_resumable_tasks DEPENDENCIES TBB::tbb)' ""
> +    ''
> +    # Disable hwloc tests on non-x86, fails to get core info without sysfs
> +    # (test_arena_constraints also segfaults trying to access an empty std::vector)
> +    # test/common/common_arena_constraints.h:292: FATAL ERROR: REQUIRE( core_infos.size() > 0 ) is NOT correct!
> +    + lib.optionalString (!stdenv.hostPlatform.isx86) ''

Could we make this unconditional, though?
