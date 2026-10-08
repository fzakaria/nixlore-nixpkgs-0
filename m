From: "michael-berg" <michael-berg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hickory-dns: v0.26.3 failing to build due to unit tests failing
Date: Thu, 08 Oct 2026 21:34:52 +0000
Message-ID: <571884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571884
X-GitHub-Login: michael-berg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I performed a standard `nixos-rebuild` to update a system, with no new configuration changes, that was updating and running fine a few days ago. hickory-dns is getting recompiled during the rebuild since it couldn't find a cached version of the package to install, and three of the unit tests are failing, causing the hickory-dns build to fail and the entire nixos-rebuild to fail. Several retries spread across the last 24 hours continue to fail.

The three failing unit tests causing the entire build to fail are:

- `named_https_tests::test_example_https_toml_startup`
- `named_quic_tests::test_example_quic_toml_startup`
- `named_rustls_tests::test_example_tls_toml_startup`

Currently, I'm not sure whether those three unit tests need to be added to the list of the skipped unit tests, or whether they should be retained as active unit tests and there is a deeper issue behind their failure. So I wanted to get some additional eyes on this issue with this bug report.

### Steps to reproduce

A working hickory-dns nix config. The following minimal config to just install and start the service with default settings should be sufficient.

```
services.hickory-dns.enable = true;
```

And then execute a nixos-rebuild command such as `nixos-rebuild boot` or `nixos-rebuild switch`.

### Expected behaviour

The hickory-dns build completes successfully so the nixos-rebuild can complete successfully.

### Screenshots

_No response_

### Relevant log output

```console
...
   Compiling hickory-resolver v0.26.3 (/build/source/crates/resolver)
   Compiling test-support v0.26.3 (/build/source/tests/test-support)
   Compiling hickory-server v0.26.3 (/build/source/crates/server)
   Compiling hickory-util v0.26.3 (/build/source/util)
   Compiling hickory-dns v0.26.3 (/build/source/bin)
   Compiling hickory-integration v0.26.3 (/build/source/tests/integration-tests)


    Finished `release` profile [optimized] target(s) in 7m 17s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/hickory_dns-86d79c04434e19c6)

running 27 tests
test config::tests::all_supported_dnssec ... ok
test config::tests::chained_store_config_error_message ... ok
test config::tests::dns_over_tls ... ok
test config::tests::dns_over_tls_rustls_and_openssl ... ok
test config::tests::chained_blocklist ... ok
test config::tests::consulting_blocklist ... ok
test config::tests::dns_over_https ... ok
test config::tests::dnssec_with_update ... ok
test config::tests::ipv4_and_ipv6 ... ok
test config::tests::ipv6_only ... ok
test config::tests::example_forwarder ... ok
test config::tests::example_recursor_opportunistic_enc_config ... ok
test config::tests::ipv4_only ... ok
test config::tests::example_recursor_config ... ok
test config::tests::single_store_config_error_message ... ok
test config::tests::test_parse_toml ... ok
test config::tests::test_parse_tls ... ok
test config::tests::file_store_zone_path ... ok
test config::tests::test_parse_zone_keys ... ok
test tests::test_hex_nsid_payload ... ok
test tests::test_string_nsid_payload ... ok
test dnssec::tests::pkcs1_pem_key ... ok
test tests::test_nsid_payload_too_long ... ok
test dnssec::tests::pkcs8_pem_key ... ok
test config::tests::example ... ok
test config::tests::test_read_config ... ok
test config::tests::test_reject_unknown_fields ... ok

test result: ok. 27 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

     Running unittests src/hickory-dns.rs (target/x86_64-unknown-linux-gnu/release/deps/hickory_dns-89fb0bcabf383d57)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/integration/main.rs (target/x86_64-unknown-linux-gnu/release/deps/integration-f681da22a6c778cb)

running 103 tests
test in_memory::test_cname_loop ... ok
test named_rustls_tests::test_example_tls_toml_startup ... FAILED
test named_rfc_9539_tests::rfc_9539_smoke_test ... ok
test named_test_rsa_dnssec::test_rrsig_ttl ... ok
test named_test_rsa_dnssec::test_rsa_sha1_fails - should panic ... ok
test named_test_rsa_dnssec::test_ecdsa_p256_pkcs8 ... ok
test named_tests::test_allow_networks_toml_startup ... ok
test named_tests::test_deny_allow_networks_toml_startup ... ok
test named_tests::test_deny_networks_toml_startup ... ok
test named_tests::test_example_toml_startup ... ok
test named_tests::test_ipv4_and_ipv6_toml_startup ... ok
test named_tests::test_ipv4_only_toml_startup ... ok
test named_tests::test_nodata_where_name_exists ... ok
test named_tests::test_nxdomain_where_no_name_exists ... ok
test named_tests::test_server_continues_on_bad_data_tcp ... ok
test named_tests::test_server_continues_on_bad_data_udp ... ok
test sqlite_tests::test_init_journal ... ok
test sqlite_tests::test_insert_and_select_record ... ok
test sqlite_tests::test_iterator ... ok
test sqlite_tests::test_new_journal ... ok
test store_file_tests::basic::file::test_a_lookup ... ok
test store_file_tests::basic::file::test_aname ... ok
test store_file_tests::basic::file::test_aname_a_lookup ... ok
test store_file_tests::basic::file::test_aname_chain ... ok
test store_file_tests::basic::file::test_cname ... ok
test store_file_tests::basic::file::test_cname_alias ... ok
test store_file_tests::basic::file::test_cname_chain ... ok
test store_file_tests::basic::file::test_dots_in_name ... ok
test store_file_tests::basic::file::test_invalid_lookup ... ok
test store_file_tests::basic::file::test_mx ... ok
test store_file_tests::basic::file::test_mx_to_null ... ok
test store_file_tests::basic::file::test_ns ... ok
test store_file_tests::basic::file::test_ns_lookup ... ok
test store_file_tests::basic::file::test_soa ... ok
test store_file_tests::basic::file::test_srv ... ok
test store_file_tests::basic::file::test_update_errors ... ok
test store_file_tests::basic::file::test_wildcard ... ok
test store_file_tests::basic::file::test_wildcard_chain ... ok
test store_file_tests::basic::file::test_wildcard_subdomain ... ok
test named_test_rsa_dnssec::test_ed25519 ... ok
test store_file_tests::dnssec::file::test_a_lookup ... ok
test store_file_tests::dnssec::file::test_aname_lookup ... ok
test store_file_tests::dnssec::file::test_ns ... ok
test store_file_tests::dnssec::file::test_nsec_nodata ... ok
test named_test_rsa_dnssec::test_dnssec_restart_with_update_journal ... ok
test store_file_tests::dnssec::file::test_nsec_nxdomain_start ... ok
test store_file_tests::dnssec::file::test_nsec_nxdomain_middle ... ok
test store_file_tests::dnssec::file::test_nsec_nxdomain_wraps_end ... ok
test store_file_tests::dnssec::file::test_soa ... ok
test store_file_tests::test_all_lines_are_loaded ... ok
test store_file_tests::test_implicit_in_class ... ok
test store_file_tests::test_ttl_wildcard ... ok
test store_file_tests::dnssec::file::test_wildcard ... ok
test store_file_tests::dnssec::file::test_wildcard_subdomain ... ok
test named_quic_tests::test_example_quic_toml_startup ... FAILED
test named_https_tests::test_example_https_toml_startup ... FAILED
test store_sqlite_tests::basic::sqlite::test_a_lookup ... ok
test store_sqlite_tests::basic::sqlite::test_aname ... ok
test store_sqlite_tests::basic::sqlite::test_aname_a_lookup ... ok
test store_sqlite_tests::basic::sqlite::test_cname ... ok
test store_sqlite_tests::basic::sqlite::test_aname_chain ... ok
test store_sqlite_tests::basic::sqlite::test_cname_alias ... ok
test store_sqlite_tests::basic::sqlite::test_cname_chain ... ok
test store_sqlite_tests::basic::sqlite::test_dots_in_name ... ok
test store_sqlite_tests::basic::sqlite::test_invalid_lookup ... ok
test store_sqlite_tests::basic::sqlite::test_mx ... ok
test store_sqlite_tests::basic::sqlite::test_ns ... ok
test store_sqlite_tests::basic::sqlite::test_mx_to_null ... ok
test store_sqlite_tests::basic::sqlite::test_ns_lookup ... ok
test store_sqlite_tests::basic::sqlite::test_srv ... ok
test store_sqlite_tests::basic::sqlite::test_soa ... ok
test store_sqlite_tests::basic::sqlite::test_wildcard ... ok
test store_sqlite_tests::basic::sqlite::test_update_errors ... ok
test store_sqlite_tests::basic::sqlite::test_wildcard_chain ... ok
test store_sqlite_tests::basic::sqlite::test_wildcard_subdomain ... ok
test store_sqlite_tests::dnssec::sqlite::test_a_lookup ... ok
test store_sqlite_tests::dnssec::sqlite::test_ns ... ok
test store_sqlite_tests::dnssec::sqlite::test_aname_lookup ... ok
test store_sqlite_tests::dnssec::sqlite::test_nsec_nodata ... ok
test store_sqlite_tests::dnssec::sqlite::test_nsec_nxdomain_middle ... ok
test store_sqlite_tests::dnssec::sqlite::test_nsec_nxdomain_start ... ok
test store_sqlite_tests::dnssec::sqlite::test_nsec_nxdomain_wraps_end ... ok
test store_sqlite_tests::dnssec::sqlite::test_soa ... ok
test store_sqlite_tests::dnssec::sqlite::test_wildcard ... ok
test store_sqlite_tests::dnssec::sqlite::test_wildcard_subdomain ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_append ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_create ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_compare_and_swap ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_append_multi ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_compare_and_swap_multi ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_create_multi ... ok
test txt_tests::test_aname_at_soa ... ok
test txt_tests::test_bad_cname_at_a ... ok
test txt_tests::test_bad_cname_at_soa ... ok
test txt_tests::test_named_root ... ok
test txt_tests::test_zone ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_delete_all ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_delete_by_rdata ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_delete_rrset ... ok
test store_sqlite_tests::dynamic_update::sqlite_update::test_delete_by_rdata_multi ... ok
test named_test_rsa_dnssec::test_ecdsa_p384_pkcs8 ... ok
test named_test_rsa_dnssec::test_rsa_sha256_pkcs8 ... ok
test named_test_rsa_dnssec::test_rsa_sha512_pkcs8 ... ok

failures:

---- named_rustls_tests::test_example_tls_toml_startup stdout ----
using server src path: ..
named cli options: Command {
    program: "/build/source/target/x86_64-unknown-linux-gnu/release/hickory-dns",
    args: [
        "/build/source/target/x86_64-unknown-linux-gnu/release/hickory-dns",
        "-d",
        "--config=../tests/test-data/test_configs/dns_over_tls_rustls_and_openssl.toml",
        "--zonedir=../tests/test-data/test_configs",
        "--port=0",
        "--tls-port=0",
        "--https-port=0",
        "--quic-port=0",
    ],
    env: CommandEnv {
        clear: false,
        vars: {
            "RUST_LOG": Some(
                "hickory_dns=debug,hickory_client=debug,hickory_proto=debug,hickory_resolver=debug,hickory_server=debug",
            ),
        },
    },
    stdout: Some(
        MakePipe,
    ),
    create_pidfd: false,
}
server starting
Test server started. ports: SocketPorts({Dns(Https): SocketPort { v4: 46169, v6: 0 }, Dns(Tcp): SocketPort { v4: 45303, v6: 0 }, Dns(Udp): SocketPort { v4: 53977, v6: 0 }, Dns(Tls): SocketPort { v4: 36047, v6: 0 }, Dns(Quic): SocketPort { v4: 44639, v6: 0 }})
using server src path: ..

thread 'named_rustls_tests::test_example_tls_toml_startup' (4784) panicked at bin/tests/integration/named_rustls_tests.rs:64:31:
client failed to connect: Io(Custom { kind: InvalidData, error: InvalidCertificate(ExpiredContext { time: UnixTime(1791492922), not_after: UnixTime(1790370063) }) })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
SRV: 2026-10-08T20:55:22.692068Z DEBUG hickory_server::server: register tcp: TcpListener { addr: 0.0.0.0:45303, fd: 10 }
SRV: 2026-10-08T20:55:22.692087Z DEBUG hickory_server::server: registered tls listener=TcpListener { addr: 0.0.0.0:36047, fd: 11 }
SRV: 2026-10-08T20:55:22.692116Z DEBUG hickory_server::server::h2_handler: registered https: TcpListener { addr: 0.0.0.0:46169, fd: 12 }
SRV: 2026-10-08T20:55:22.694645Z DEBUG hickory_server::server: starting TLS request src_addr=127.0.0.1:36812

---- named_quic_tests::test_example_quic_toml_startup stdout ----
using server src path: ..
named cli options: Command {
    program: "/build/source/target/x86_64-unknown-linux-gnu/release/hickory-dns",
    args: [
        "/build/source/target/x86_64-unknown-linux-gnu/release/hickory-dns",
        "-d",
        "--config=../tests/test-data/test_configs/dns_over_quic.toml",
        "--zonedir=../tests/test-data/test_configs",
        "--port=0",
        "--tls-port=0",
        "--https-port=0",
        "--quic-port=0",
    ],
    env: CommandEnv {
        clear: false,
        vars: {
            "RUST_LOG": Some(
                "hickory_dns=debug,hickory_client=debug,hickory_proto=debug,hickory_resolver=debug,hickory_server=debug",
            ),
        },
    },
    stdout: Some(
        MakePipe,
    ),
    create_pidfd: false,
}
server starting
Test server started. ports: SocketPorts({Dns(Quic): SocketPort { v4: 56152, v6: 0 }, Dns(Udp): SocketPort { v4: 50935, v6: 0 }, Dns(Tcp): SocketPort { v4: 43219, v6: 0 }, Dns(Https): SocketPort { v4: 35233, v6: 0 }, Dns(Tls): SocketPort { v4: 39951, v6: 0 }})
using server src path: .. and quic_port: Some(56152)

thread 'named_quic_tests::test_example_quic_toml_startup' (4782) panicked at bin/tests/integration/named_quic_tests.rs:59:14:
client failed to connect: Io(Custom { kind: Other, error: TransportError(Error { code: Code::crypto(2d), frame: None, reason: "invalid peer certificate: certificate expired: verification time 1791492923 (UNIX), but certificate is not valid after 1790370063 (1122860 seconds ago)" }) })

---- named_https_tests::test_example_https_toml_startup stdout ----
using server src path: ..
named cli options: Command {
    program: "/build/source/target/x86_64-unknown-linux-gnu/release/hickory-dns",
    args: [
        "/build/source/target/x86_64-unknown-linux-gnu/release/hickory-dns",
        "-d",
        "--config=../tests/test-data/test_configs/dns_over_https.toml",
        "--zonedir=../tests/test-data/test_configs",
        "--port=0",
        "--tls-port=0",
        "--https-port=0",
        "--quic-port=0",
    ],
    env: CommandEnv {
        clear: false,
        vars: {
            "RUST_LOG": Some(
                "hickory_dns=debug,hickory_client=debug,hickory_proto=debug,hickory_resolver=debug,hickory_server=debug",
            ),
        },
    },
    stdout: Some(
        MakePipe,
    ),
    create_pidfd: false,
}
server starting
Test server started. ports: SocketPorts({Dns(Tcp): SocketPort { v4: 33975, v6: 0 }, Dns(Udp): SocketPort { v4: 46700, v6: 0 }, Dns(Tls): SocketPort { v4: 38323, v6: 0 }, Dns(Quic): SocketPort { v4: 47423, v6: 0 }, Dns(Https): SocketPort { v4: 34383, v6: 0 }})
using server src path: ..

thread 'named_https_tests::test_example_https_toml_startup' (4781) panicked at bin/tests/integration/named_https_tests.rs:68:10:
called `Result::unwrap()` on an `Err` value: Io(Custom { kind: InvalidData, error: InvalidCertificate(ExpiredContext { time: UnixTime(1791492923), not_after: UnixTime(1790370063) }) })
SRV: 2026-10-08T20:55:23.696342Z DEBUG hickory_server::server::h2_handler: starting HTTPS request from: 127.0.0.1:57262


failures:
    named_https_tests::test_example_https_toml_startup
    named_quic_tests::test_example_quic_toml_startup
    named_rustls_tests::test_example_tls_toml_startup

test result: FAILED. 100 passed; 3 failed; 0 ignored; 0 measured; 2 filtered out; finished in 15.17s

error: test failed, to rerun pass `-p hickory-dns --test integration`
error: Cannot build '/nix/store/88x4bss2ax9avf5a67iqqci5q4zs5wby-hickory-dns-0.26.3.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/qryiqmh5lvksrnlc2b41bxryh04aq93v-hickory-dns-0.26.3
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.05 (Yarara), 26.05.11275.b25309931cfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/6nwyyv4fjikman6zm1b6c48pr5waxy51-nixos-26.05/nixos`

### Notify maintainers

@adamcstephens 
@uninsane 
@cpu

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571884
