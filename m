From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 04 Nov 2026 06:30:04 +0000
Message-ID: <569784.rc4464401900@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4461403787@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4461403787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4464401900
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

Last time I checked (which was for 0.41 or 0.40, can't remember), there was not a single test file where I disabled all tests. I could move some of these to `disabledTestPaths` but that will inevitably result in _some_ disabled tests that would otherwise pass.

I'll have a summary prepared then we can weigh the benefits but but my personal preference would be to keep the messy long list of disabled tests for maximum coverage. I'll update when I have the full mapping of files to disabled tests with counts.
