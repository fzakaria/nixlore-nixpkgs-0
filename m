From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 04 Nov 2026 22:20:40 +0000
Message-ID: <569784.rc4474074184@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4461403787@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4461403787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4474074184
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,296 @@
> [...]
> +    # makes them flaky without exercising a platform-specific code path.
> +    "test_non_ml_prework_does_not_consume_the_ml_budget"
> +    "test_cold_remote_call_is_bounded_as_a_whole_by_the_ml_budget"
> +    "test_saturated_remote_calls_fail_open_without_queueing_their_payloads"
> +    "test_slow_drip_response_is_cut_off_at_an_absolute_deadline"
> +    "test_single_cache_miss_deadline_starts_before_kompress_load"
> +    # Darwin has a 104-byte UNIX socket path limit, which Nix's pytest temporary-directory paths exceed.
> +    "test_prepare_accepts_a_sticky_world_writable_parent"

I grouped the disabled tests by files now, and added the counts of the total number of tests above each group. There is not a single file where I need to disable every test.

These comments might be annoying to maintain so I'm happy to remove them if you wish; or I can keep them as a reference. I can also disable _some_ files if you wish.
