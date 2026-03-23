From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 10.9.1 -> 10.10.1
Date: Mon, 23 Mar 2026 10:13:52 +0000
Message-ID: <488954.c4109461599@nixpkgs.nixlore.dev>
In-Reply-To: <488954@nixpkgs.nixlore.dev>
References: <488954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488954#issuecomment-4109461599
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488954`
Commit: `c5941a7a8654b88a5b4112a78200befa4df9b14c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- solana-cli

  :white_check_mark: 19 packages built:

- autotier
- haskellPackages.haskoin-node
- haskellPackages.haskoin-node.doc
- haskellPackages.haskoin-store
- haskellPackages.haskoin-store.doc
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-haskell-jprupp.doc
- haskellPackages.rocksdb-haskell.doc
- haskellPackages.rocksdb-query
- haskellPackages.rocksdb-query.doc
- matrix-conduit
- rocksdb
- rocksdb.tools
- stalwart
- stalwart-enterprise
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- stalwart
- stalwart-enterprise

  :white_check_mark: 15 packages built:

- haskellPackages.haskoin-node
- haskellPackages.haskoin-node.doc
- haskellPackages.haskoin-store
- haskellPackages.haskoin-store.doc
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-haskell-jprupp.doc
- haskellPackages.rocksdb-haskell.doc
- haskellPackages.rocksdb-query
- haskellPackages.rocksdb-query.doc
- matrix-conduit
- rocksdb
- rocksdb.tools
- solana-cli
- surrealdb

---

Error logs: `x86_64-linux`

solana-cli
<pre>   Compiling solana-ledger v3.0.12 (/build/source/ledger)
   Compiling solana-gossip v3.0.12 (/build/source/gossip)
   Compiling solana-poh v3.0.12 (/build/source/poh)
   Compiling solana-genesis v3.0.12 (/build/source/genesis)
   Compiling solana-unified-scheduler-pool v3.0.12 (/build/source/unified-scheduler-pool)
   Compiling solana-rpc v3.0.12 (/build/source/rpc)
   Compiling agave-votor v3.0.12 (/build/source/votor)
   Compiling solana-geyser-plugin-manager v3.0.12 (/build/source/geyser-plugin-manager)
   Compiling solana-turbine v3.0.12 (/build/source/turbine)
   Compiling solana-core v3.0.12 (/build/source/core)
error: unnecessary `unsafe` block
   --&gt; core/src/system_monitor_service.rs:729:9
    |
729 |         unsafe {
    |         ^^^^^^ unnecessary `unsafe` block
    |
    = note: `-D unused-unsafe` implied by `-D warnings`
    = help: to override `-D warnings` add `#[allow(unused_unsafe)]`

error: could not compile `solana-core` (lib) due to 1 previous error</pre>

---

Error logs: `aarch64-darwin`

stalwart
<pre>thread &#x27;smtp::outbound::tls::starttls_optional&#x27; (3345323) panicked at tests/src/smtp/inbound/mod.rs:47:23:
No queue event received.

---- smtp::outbound::mta_sts::mta_sts_verify stdout ----

thread &#x27;smtp::outbound::mta_sts::mta_sts_verify&#x27; (3345306) panicked at tests/src/smtp/inbound/mod.rs:47:23:
No queue event received.

failures:
    smtp::outbound::dane::dane_verify
    smtp::outbound::fallback_relay::fallback_relay
    smtp::outbound::ip_lookup::ip_lookup_strategy
    smtp::outbound::mta_sts::mta_sts_verify
    smtp::outbound::tls::starttls_optional
    smtp::queue::manager::queue_due

test result: FAILED(B. 32 passed; 6 failed; 5 ignored; 0 measured; 29 filtered out; finished in 12.38s

error: test failed, to rerun pass `-p tests --lib`</pre>

stalwart-enterprise
<pre>thread &#x27;smtp::outbound::fallback_relay::fallback_relay&#x27; (3349015) panicked at tests/src/smtp/inbound/mod.rs:47:23:
No queue event received.

---- smtp::outbound::mta_sts::mta_sts_verify stdout ----

thread &#x27;smtp::outbound::mta_sts::mta_sts_verify&#x27; (3349022) panicked at tests/src/smtp/inbound/mod.rs:47:23:
No queue event received.

failures:
    smtp::outbound::dane::dane_verify
    smtp::outbound::fallback_relay::fallback_relay
    smtp::outbound::ip_lookup::ip_lookup_strategy
    smtp::outbound::mta_sts::mta_sts_verify
    smtp::outbound::tls::starttls_optional
    smtp::queue::manager::queue_due

test result: FAILED(B. 32 passed; 6 failed; 5 ignored; 0 measured; 29 filtered out; finished in 18.00s

error: test failed, to rerun pass `-p tests --lib`</pre>
