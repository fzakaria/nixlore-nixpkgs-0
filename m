From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 15:35:54 +0000
Message-ID: <585169.c6744099298@nixpkgs.nixlore.dev>
In-Reply-To: <585169@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#issuecomment-6744099298
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I built it on my machine, but the checkPhase failed. 
```
matrix-tuwunel> failures:
matrix-tuwunel>
matrix-tuwunel> ---- profile::tests::remote::nullable::old_null_rows_remain_in_the_bounded_union stdout ----
matrix-tuwunel> Error: isolated service test profile::tests::remote::nullable::old_null_rows_remain_in_the_bounded_union failed with signal: 6 (SIGABRT)
matrix-tuwunel>
matrix-tuwunel> ---- profile::tests::remote::selected_fields_bound_raw_count_and_name_bytes stdout ----
matrix-tuwunel> Error: isolated service test profile::tests::remote::selected_fields_bound_raw_count_and_name_bytes failed with signal: 6 (SIGABRT)
matrix-tuwunel>
matrix-tuwunel> ---- resolver::tests::literal_routes_apply_default_policy_and_preserve_authority stdout ----
matrix-tuwunel> Error: isolated service test resolver::tests::literal_routes_apply_default_policy_and_preserve_authority failed with exit status: 101
matrix-tuwunel>
matrix-tuwunel> ---- resolver::tests::empty_literal_denylist_allows_private_and_unspecified_routes stdout ----
matrix-tuwunel> Error: isolated service test resolver::tests::empty_literal_denylist_allows_private_and_unspecified_routes failed with exit status: 101
matrix-tuwunel>
matrix-tuwunel> ---- resolver::tests::delegated_ipv6_routes_preserve_their_authority stdout ----
matrix-tuwunel> Error: isolated service test resolver::tests::delegated_ipv6_routes_preserve_their_authority failed with exit status: 101
matrix-tuwunel>
matrix-tuwunel> ---- migrations::injectivity::seen::tests::runner_contains_errors_and_honors_only_its_marker stdout ----
matrix-tuwunel> Error: isolated service test migrations::injectivity::seen::tests::runner_contains_errors_and_honors_only_its_marker failed with exit status: 101
matrix-tuwunel>
matrix-tuwunel>
matrix-tuwunel> failures:
matrix-tuwunel>     migrations::injectivity::seen::tests::runner_contains_errors_and_honors_only_its_marker
matrix-tuwunel>     profile::tests::remote::nullable::old_null_rows_remain_in_the_bounded_union
matrix-tuwunel>     profile::tests::remote::selected_fields_bound_raw_count_and_name_bytes
matrix-tuwunel>     resolver::tests::delegated_ipv6_routes_preserve_their_authority
matrix-tuwunel>     resolver::tests::empty_literal_denylist_allows_private_and_unspecified_routes
matrix-tuwunel>     resolver::tests::literal_routes_apply_default_policy_and_preserve_authority
matrix-tuwunel>
matrix-tuwunel> test result: FAILED. 705 passed; 6 failed; 2 ignored; 0 measured; 0 filtered out; finished in 9.26s
matrix-tuwunel>
matrix-tuwunel> error: test failed, to rerun pass `-p tuwunel_service --lib`
```
Obviously others' builds have succeeded. Is this flaky or something? This is on x86 linux.
