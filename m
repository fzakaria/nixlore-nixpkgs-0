From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Wed, 17 Dec 2025 11:31:38 +0000
Message-ID: <471386.rc2626700126@nixpkgs.nixlore.dev>
In-Reply-To: <471386.rc2624105560@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.rc2624105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r2626700126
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

Yes, this makes perfect sense.

I have provided a list of `--skip` flags, which exclude

failing tests (due to external network access)
- `dns_over_https::server::tests::query_doh_wireformat_get`
- `dns_over_https::server::tests::query_doh_wireformat_post`
- `dns_over_https::server::tests::wrong_content_type`
- `external_ip::providers::icanhazip::tests::test_ipv4`
- `external_ip::providers::identme::tests::test_ipv4`
- `external_ip::providers::ipifyorg::tests::test_ipv4`
- `external_ip::providers::ipinfoio::tests::test_ipv4`
- `external_ip::providers::myip::tests::test_ipv4`
- `external_ip::resolver::tests::test_ipv4`
- `resolution::dns_socket::tests::recursion_cname_icann`
- `resolution::dns_socket::tests::recursion_cname_icann_with_tld`
- `resolution::dns_socket::tests::recursion_cname_infinite`
- `resolution::dns_socket::tests::recursion_cname_pkd`
- `resolution::dns_socket::tests::recursion_cname_pkd2`
- `resolution::dns_socket::tests::recursion_not_found1`
- `resolution::dns_socket::tests::recursion_not_found2`
- `resolution::dns_socket::tests::recursion_ns_pkd`
- `resolution::dns_socket::tests::recursion_ns_soa_icann`
- `resolution::pkd::bootstrap_nodes::tests::query_bootstrap_node`
- `resolution::pkd::bootstrap_nodes::tests::query_bootstrap_nodes`
- `resolution::pkd::bootstrap_nodes::tests::query_domain`
- `resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1`
- `resolution::pkd::pkarr_resolver::tests::query_domain`
- `resolution::pkd::pkarr_resolver::tests::query_invalid_pubkey`
- `resolution::pkd::pkarr_resolver::tests::query_pubkey`
- `resolution::pkd::query_matcher::tests::a_question_with_cname`
- `resolution::pkd::query_matcher::tests::a_question_with_ns`
- `resolution::pkd::query_matcher::tests::a_question_with_ns_subdomain`
- `resolution::pkd::query_matcher::tests::simple_a_query`
- `resolution::pkd::query_matcher::tests::simple_a_question`

while preserving

succeeding tests
- `resolution::dns_packets::parsed_packet::tests::new`
- `resolution::dns_packets::parsed_query::tests::new`
- `resolution::dns_packets::parsed_query::tests::tryfrom_parsed_packet`
- `resolution::pkd::pkarr_cache::tests::cache_size`
- `resolution::pkd::pkarr_cache::tests::insert_get`
- `resolution::pkd::pkarr_cache::tests::keep_newer_cached_packet`
- `resolution::pkd::pkarr_cache::tests::not_found_not_overriding_cached_packet`
- `resolution::pkd::pkarr_cache::tests::override_old_cached_packet`
- `resolution::pkd::pkarr_cache::tests::override_old_not_found_cached_packet`
- `resolution::pkd::pkarr_cache::tests::packet_memory_size`
- `resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet3`
- `resolution::pkd::top_level_domain::tests::add_success_1_label`
- `resolution::pkd::top_level_domain::tests::add_success_2_label`
- `resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_fail_1_label`
- `resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_fail_2_label_no_pubkey`
- `resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_fail_2_label_wrong_tld`
- `resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_valid_2_label`
- `resolution::pkd::top_level_domain::tests::is_pkarr_with_tld_valid_3_label`
- `resolution::pkd::top_level_domain::tests::remove_tld_success_2_labels`
- `resolution::pkd::top_level_domain::tests::remove_tld_success_3_labels`
- `resolution::response_cache::tests::add_and_get`
- `resolution::response_cache::tests::outdated_get`
- `resolution::response_cache::tests::zero_cache_size`
- `simple_zone::tests::test_create_entries`
- `simple_zone::tests::test_read_zone_txt1`
- `simple_zone::tests::test_read_zone_txt3`
- `simple_zone::tests::test_read_zone_txt2`
- `simple_zone::tests::test_transform`
- `simple_zone::tests::test_pkarr_records`
