From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Wed, 17 Dec 2025 10:07:29 +0000
Message-ID: <471386.rc2626406908@nixpkgs.nixlore.dev>
In-Reply-To: <471386.rc2624105560@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.rc2624105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r2626406908
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "pkdns";
> +    rev = "v${version}";
> +    hash = "sha256-2bLOl4xDSoNwmGzaaGVmjlzifJjftRID5iSof4D/SfU=";
> +  };
> +
> +  cargoHash = "sha256-sbJb+rdrabmbHsv9ijc/APvTtRrZHSrgAlSPzYrgLTc=";
> +
> +  doCheck = false;

Yes, unfortunately, the tests rely on an external network.

build logs
```
running 47 tests
test resolution::dns_packets::parsed_query::tests::tryfrom_parsed_packet ... ok
test resolution::dns_packets::parsed_packet::tests::new ... ok
test resolution::dns_packets::parsed_query::tests::new ... ok
test dns_over_https::server::tests::wrong_content_type ... FAILED
test dns_over_https::server::tests::query_doh_wireformat_get ... FAILED
test dns_over_https::server::tests::query_doh_wireformat_post ... FAILED
test resolution::dns_socket::tests::recursion_cname_infinite ... FAILED
test resolution::dns_socket::tests::recursion_cname_icann ... FAILED
test resolution::dns_socket::tests::recursion_not_found2 ... FAILED
test resolution::pkd::bootstrap_nodes::tests::query_bootstrap_node ... FAILED
test resolution::dns_socket::tests::recursion_ns_soa_icann ... FAILED
test resolution::pkd::bootstrap_nodes::tests::query_bootstrap_nodes ... FAILED
test resolution::pkd::bootstrap_nodes::tests::query_domain ... FAILED
test resolution::pkd::pkarr_cache::tests::keep_newer_cached_packet ... ok
test resolution::pkd::pkarr_cache::tests::not_found_not_overriding_cached_packet ... ok
test resolution::pkd::pkarr_cache::tests::override_old_cached_packet ... ok
test resolution::pkd::pkarr_cache::tests::cache_size ... ok
test resolution::pkd::pkarr_cache::tests::override_old_not_found_cached_packet ... ok
test resolution::pkd::pkarr_cache::tests::insert_get ... ok
test resolution::pkd::pkarr_cache::tests::packet_memory_size ... ok
test resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1 ... FAILED
test resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet3 ... ok
test resolution::pkd::pkarr_resolver::tests::query_invalid_pubkey ... FAILED
test resolution::pkd::query_matcher::tests::a_question_with_cname ... FAILED
test resolution::dns_socket::tests::recursion_not_found1 ... FAILED
test resolution::dns_socket::tests::recursion_cname_pkd2 ... FAILED
test resolution::dns_socket::tests::recursion_ns_pkd ... FAILED
test resolution::pkd::query_matcher::tests::a_question_with_ns ... FAILED
test resolution::pkd::top_level_domain::tests::add_success_1_label ... ok
test resolution::pkd::query_matcher::tests::a_question_with_ns_subdomain ... FAILED
test resolution::pkd::query_matcher::tests::simple_a_query ... FAILED
test resolution::pkd::query_matcher::tests::simple_a_question ... FAILED
test resolution::pkd::top_level_domain::tests::add_success_2_label ... ok
test resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_fail_1_label ... ok
test resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_fail_2_label_no_pubkey ... ok
test resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_fail_2_label_wrong_tld ... ok
test resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_valid_2_label ... ok
test resolution::pkd::top_level_domain::tests::remove_tld_success_2_labels ... ok
test resolution::pkd::top_level_domain::tests::remove_tld_success_3_labels ... ok
test resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_valid_3_label ... ok
test resolution::response_cache::tests::add_and_get ... ok
test resolution::response_cache::tests::outdated_get ... ok
test resolution::response_cache::tests::zero_cache_size ... ok
test resolution::dns_socket::tests::recursion_cname_icann_with_tld ... FAILED
test resolution::dns_socket::tests::recursion_cname_pkd ... FAILED
test resolution::pkd::pkarr_resolver::tests::query_pubkey ... FAILED
test resolution::pkd::pkarr_resolver::tests::query_domain ... FAILED

failures:

---- dns_over_https::server::tests::wrong_content_type stdout ----

thread 'dns_over_https::server::tests::wrong_content_type' (6505) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- dns_over_https::server::tests::query_doh_wireformat_get stdout ----
2025-12-17T09:34:19.112708Z DEBUG query_doh_wireformat_get: pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'dns_over_https::server::tests::query_doh_wireformat_get' (6503) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- dns_over_https::server::tests::query_doh_wireformat_post stdout ----
2025-12-17T09:34:19.112708Z DEBUG query_doh_wireformat_post: pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'dns_over_https::server::tests::query_doh_wireformat_post' (6504) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_cname_infinite stdout ----
2025-12-17T09:34:19.144569Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_cname_infinite' (6511) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_cname_icann stdout ----
2025-12-17T09:34:19.144609Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_cname_icann' (6509) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_not_found2 stdout ----
2025-12-17T09:34:19.144609Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_not_found2' (6521) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::bootstrap_nodes::tests::query_bootstrap_node stdout ----

thread 'resolution::pkd::bootstrap_nodes::tests::query_bootstrap_node' (6526) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:139:67:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_ns_soa_icann stdout ----
2025-12-17T09:34:19.145166Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_ns_soa_icann' (6525) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::bootstrap_nodes::tests::query_bootstrap_nodes stdout ----

thread 'resolution::pkd::bootstrap_nodes::tests::query_bootstrap_nodes' (6527) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:147:67:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::bootstrap_nodes::tests::query_domain stdout ----

thread 'resolution::pkd::bootstrap_nodes::tests::query_domain' (6528) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:131:67:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1 stdout ----
2025-12-17T09:34:19.147582Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1' (6536) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::pkarr_resolver::tests::query_invalid_pubkey stdout ----
2025-12-17T09:34:19.147842Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::pkarr_resolver::tests::query_invalid_pubkey' (6539) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::query_matcher::tests::a_question_with_cname stdout ----
2025-12-17T09:34:19.148267Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::query_matcher::tests::a_question_with_cname' (6542) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_not_found1 stdout ----
2025-12-17T09:34:19.148512Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_not_found1' (6514) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_cname_pkd2 stdout ----
2025-12-17T09:34:19.148488Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_cname_pkd2' (6513) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_ns_pkd stdout ----
2025-12-17T09:34:19.148480Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_ns_pkd' (6522) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::query_matcher::tests::a_question_with_ns stdout ----
2025-12-17T09:34:19.148744Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::query_matcher::tests::a_question_with_ns' (6544) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::query_matcher::tests::a_question_with_ns_subdomain stdout ----
2025-12-17T09:34:19.149262Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::query_matcher::tests::a_question_with_ns_subdomain' (6545) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::query_matcher::tests::simple_a_query stdout ----
2025-12-17T09:34:19.149260Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::query_matcher::tests::simple_a_query' (6546) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::query_matcher::tests::simple_a_question stdout ----
2025-12-17T09:34:19.149326Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::pkd::query_matcher::tests::simple_a_question' (6547) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_cname_icann_with_tld stdout ----
2025-12-17T09:34:19.152469Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_cname_icann_with_tld' (6510) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::dns_socket::tests::recursion_cname_pkd stdout ----
2025-12-17T09:34:19.152473Z DEBUG pkdns::resolution::pkd::pkarr_resolver: Connecting to the DNS forward server 8.8.8.8:53...

thread 'resolution::dns_socket::tests::recursion_cname_pkd' (6512) panicked at server/src/resolution/pkd/bootstrap_nodes.rs:118:68:
called `Result::unwrap()` on an `Err` value: SocketError(Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" })

---- resolution::pkd::pkarr_resolver::tests::query_pubkey stdout ----

thread 'resolution::pkd::pkarr_resolver::tests::query_pubkey' (6540) panicked at server/src/resolution/pkd/pkarr_resolver.rs:364:16:
Should have published.: Query(NoClosestNodes)

---- resolution::pkd::pkarr_resolver::tests::query_domain stdout ----

thread 'resolution::pkd::pkarr_resolver::tests::query_domain' (6538) panicked at server/src/resolution/pkd/pkarr_resolver.rs:364:16:
Should have published.: Query(NoClosestNodes)


failures:
    dns_over_https::server::tests::query_doh_wireformat_get
    dns_over_https::server::tests::query_doh_wireformat_post
    dns_over_https::server::tests::wrong_content_type
    resolution::dns_socket::tests::recursion_cname_icann
    resolution::dns_socket::tests::recursion_cname_icann_with_tld
    resolution::dns_socket::tests::recursion_cname_infinite
    resolution::dns_socket::tests::recursion_cname_pkd
    resolution::dns_socket::tests::recursion_cname_pkd2
    resolution::dns_socket::tests::recursion_not_found1
    resolution::dns_socket::tests::recursion_not_found2
    resolution::dns_socket::tests::recursion_ns_pkd
    resolution::dns_socket::tests::recursion_ns_soa_icann
    resolution::pkd::bootstrap_nodes::tests::query_bootstrap_node
    resolution::pkd::bootstrap_nodes::tests::query_bootstrap_nodes
    resolution::pkd::bootstrap_nodes::tests::query_domain
    resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1
    resolution::pkd::pkarr_resolver::tests::query_domain
    resolution::pkd::pkarr_resolver::tests::query_invalid_pubkey
    resolution::pkd::pkarr_resolver::tests::query_pubkey
    resolution::pkd::query_matcher::tests::a_question_with_cname
    resolution::pkd::query_matcher::tests::a_question_with_ns
    resolution::pkd::query_matcher::tests::a_question_with_ns_subdomain
    resolution::pkd::query_matcher::tests::simple_a_query
    resolution::pkd::query_matcher::tests::simple_a_question

test result: FAILED. 23 passed; 24 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s

error: test failed, to rerun pass `-p pkdns --bin pkdns`
error: Cannot build '/nix/store/kwy8z5x1ighrpaadljqzlwl0svcgwclq-pkdns-0.7.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/5a7scdkw0af9hgz7sp563zk1x1sbgzyr-pkdns-0.7.1
       Last 25 log lines:
       >     resolution::dns_socket::tests::recursion_cname_icann
       >     resolution::dns_socket::tests::recursion_cname_icann_with_tld
       >     resolution::dns_socket::tests::recursion_cname_infinite
       >     resolution::dns_socket::tests::recursion_cname_pkd
       >     resolution::dns_socket::tests::recursion_cname_pkd2
       >     resolution::dns_socket::tests::recursion_not_found1
       >     resolution::dns_socket::tests::recursion_not_found2
       >     resolution::dns_socket::tests::recursion_ns_pkd
       >     resolution::dns_socket::tests::recursion_ns_soa_icann
       >     resolution::pkd::bootstrap_nodes::tests::query_bootstrap_node
       >     resolution::pkd::bootstrap_nodes::tests::query_bootstrap_nodes
       >     resolution::pkd::bootstrap_nodes::tests::query_domain
       >     resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1
       >     resolution::pkd::pkarr_resolver::tests::query_domain
       >     resolution::pkd::pkarr_resolver::tests::query_invalid_pubkey
       >     resolution::pkd::pkarr_resolver::tests::query_pubkey
       >     resolution::pkd::query_matcher::tests::a_question_with_cname
       >     resolution::pkd::query_matcher::tests::a_question_with_ns
       >     resolution::pkd::query_matcher::tests::a_question_with_ns_subdomain
       >     resolution::pkd::query_matcher::tests::simple_a_query
       >     resolution::pkd::query_matcher::tests::simple_a_question
       >
       > test result: FAILED. 23 passed; 24 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s
       >
       > error: test failed, to rerun pass `-p pkdns --bin pkdns`
       For full logs, run:
         nix log /nix/store/kwy8z5x1ighrpaadljqzlwl0svcgwclq-pkdns-0.7.1.drv
```
