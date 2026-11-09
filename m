From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.2 -> 2.12.3
Date: Mon, 09 Nov 2026 17:13:56 +0000
Message-ID: <585482.c6746455545@nixpkgs.nixlore.dev>
In-Reply-To: <585482@nixpkgs.nixlore.dev>
References: <585482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585482#issuecomment-6746455545
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked this tag with `cargo audit`
```
error: 24 vulnerabilities found!
warning: 20 allowed warnings found
```
Patch in this PR or a follow-up, or wait for upstream? I guess an upstream issue is required to get this fixed. Looks like a systemic problem with security backports.

cargo-audit report for netdata v2.12.3
```
❯ cargo audit
    Fetching advisory database from `https://github.com/RustSec/advisory-db.git`
      Loaded 1430 security advisories (from /*redacted*/.cargo/advisory-db)
    Updating crates.io index
    Scanning Cargo.lock for vulnerabilities (613 crate dependencies)
Crate:     ctutils
Version:   0.4.2
Title:     Non-constant-time mask generation and `u128` comparisons
Date:      2026-10-23
ID:        RUSTSEC-2026-0385
URL:       https://github.com/RustCrypto/utils/pull/1569
Solution:  Upgrade to >=0.4.4

Crate:     h2
Version:   0.4.15
Title:     h2 unbounded empty DATA frames
Date:      2026-08-17
ID:        RUSTSEC-2026-0258
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0258
Solution:  Upgrade to >=0.4.16

Crate:     pulldown-cmark
Version:   0.13.4
Title:     Quadratic parsing of nested image wikilinks with `ENABLE_WIKILINKS`
Date:      2026-10-28
ID:        RUSTSEC-2026-0433
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0433
Severity:  7.5 (high)
Solution:  Upgrade to >=0.13.6

Crate:     pulldown-cmark
Version:   0.13.4
Title:     Exponential event growth with `ENABLE_WIKILINKS`
Date:      2026-10-18
ID:        RUSTSEC-2026-0414
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0414
Severity:  7.5 (high)
Solution:  Upgrade to >=0.13.5

Crate:     quick-xml
Version:   0.39.4
Title:     Unbounded namespace-declaration allocation in `NsReader` enables memory-exhaustion denial of service
Date:      2026-06-29
ID:        RUSTSEC-2026-0195
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0195
Severity:  7.5 (high)
Solution:  Upgrade to >=0.41.0

Crate:     quick-xml
Version:   0.39.4
Title:     Quadratic run time when checking a start tag for duplicate attribute names
Date:      2026-06-29
ID:        RUSTSEC-2026-0194
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0194
Severity:  7.5 (high)
Solution:  Upgrade to >=0.41.0

Crate:     quinn-proto
Version:   0.11.16
Title:     Zero-length DATAGRAM frames bypass the receive buffer limit in quinn-proto
Date:      2026-08-17
ID:        RUSTSEC-2026-0342
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0342
Solution:  Upgrade to >=0.11.17

Crate:     quinn-proto
Version:   0.11.16
Title:     Unbounded growth of pending connection ID retirements in quinn-proto
Date:      2026-08-17
ID:        RUSTSEC-2026-0339
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0339
Solution:  Upgrade to >=0.11.17

Crate:     quinn-proto
Version:   0.11.16
Title:     Peer minimum ACK delay can panic quinn-proto when ACK_FREQUENCY transmission is enabled
Date:      2026-09-14
ID:        RUSTSEC-2026-0340
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0340
Severity:  7.5 (high)
Solution:  Upgrade to >=0.11.18

Crate:     quinn-proto
Version:   0.11.16
Title:     Remote peer can panic quinn-proto with zero-length STREAM frames during unordered reads
Date:      2026-09-14
ID:        RUSTSEC-2026-0338
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0338
Solution:  Upgrade to >=0.11.18

Crate:     quinn-proto
Version:   0.11.16
Title:     Stream reassembly memory-exhaustion guard in quinn-proto can be bypassed
Date:      2026-08-17
ID:        RUSTSEC-2026-0341
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0341
Severity:  7.5 (high)
Solution:  Upgrade to >=0.11.17

Crate:     rustls
Version:   0.23.42
Title:     Unauthenticated ServerHello can downgrade later connections to classical key exchange
Date:      2026-10-14
ID:        RUSTSEC-2026-0349
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0349
Severity:  3.7 (low)
Solution:  Upgrade to >=0.23.46

Crate:     rustls
Version:   0.23.42
Title:     Brotli certificate decompression can allocate up to 1 GiB before authentication
Date:      2026-10-14
ID:        RUSTSEC-2026-0348
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0348
Severity:  3.7 (low)
Solution:  Upgrade to >=0.23.46

Crate:     rustls
Version:   0.23.42
Title:     `Debug` impls for client session values expose TLS secrets
Date:      2026-10-14
ID:        RUSTSEC-2026-0346
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0346
Severity:  4 (medium)
Solution:  Upgrade to >=0.23.46

Crate:     rustls
Version:   0.23.42
Title:     TLS 1.3 handshake messages incorrectly accepted across encryption level boundaries
Date:      2026-09-14
ID:        RUSTSEC-2026-0285
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0285
Severity:  5.3 (medium)
Solution:  Upgrade to >=0.23.45

Crate:     rustls-webpki
Version:   0.103.13
Title:     Certificate verification may accept distrusted intermediates
Date:      2026-10-20
ID:        RUSTSEC-2026-0382
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0382
Solution:  Upgrade to >=0.103.16, <0.104.0-alpha.1 OR >=0.104.0-alpha.8

Crate:     ruzstd
Version:   0.8.3
Title:     Decompression bomb in `ruzstd`: a tiny input can exhaust memory (OOM)
Date:      2026-10-11
ID:        RUSTSEC-2026-0344
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0344
Severity:  7.5 (high)
Solution:  Upgrade to >=0.9.1

Crate:     ruzstd
Version:   0.9.0
Title:     Decompression bomb in `ruzstd`: a tiny input can exhaust memory (OOM)
Date:      2026-10-11
ID:        RUSTSEC-2026-0344
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0344
Severity:  7.5 (high)
Solution:  Upgrade to >=0.9.1

Crate:     webpki-root-certs
Version:   1.0.8
Title:     Bundled root certificates allow trust in distrusted emSign intermediates
Date:      2026-10-19
ID:        RUSTSEC-2026-0383
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0383
Solution:  Upgrade to >=1.0.10

Crate:     webpki-roots
Version:   1.0.8
Title:     Bundled root certificates allow trust in distrusted emSign intermediates
Date:      2026-10-19
ID:        RUSTSEC-2026-0381
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0381
Solution:  Upgrade to >=1.0.10

Crate:     zstd
Version:   0.13.3
Title:     Data from an abandoned stream leaks into the next stream on a reused context
Date:      2026-10-16
ID:        RUSTSEC-2026-0391
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0391
Solution:  Upgrade to ^0.13.4 OR >=0.14.3

Crate:     zstd-safe
Version:   7.2.4
Title:     Uninitialized memory exposed when streaming decompression of a legacy frame fails
Date:      2026-10-16
ID:        RUSTSEC-2026-0403
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0403
Solution:  Upgrade to ^7.4.0 OR >=8.2.0

Crate:     zstd-safe
Version:   7.2.4
Title:     `Seekable::decompress` sets a `Vec` length beyond its capacity for offsets past the end
Date:      2026-10-16
ID:        RUSTSEC-2026-0398
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0398
Solution:  Upgrade to ^7.4.0 OR >=8.2.0

Crate:     zstd-sys
Version:   2.0.16+zstd.1.5.7
Title:     WebAssembly allocator shim corrupts memory on allocation failure
Date:      2026-10-16
ID:        RUSTSEC-2026-0410
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0410
Solution:  Upgrade to >=2.1.2

Crate:     bincode
Version:   1.3.3
Warning:   unmaintained
Title:     Bincode is unmaintained
Date:      2025-12-16
ID:        RUSTSEC-2025-0141
URL:       https://rustsec.org/advisories/RUSTSEC-2025-0141

Crate:     bincode
Version:   2.0.1
Warning:   unmaintained
Title:     Bincode is unmaintained
Date:      2025-12-16
ID:        RUSTSEC-2025-0141
URL:       https://rustsec.org/advisories/RUSTSEC-2025-0141

Crate:     fxhash
Version:   0.2.1
Warning:   unmaintained
Title:     fxhash - no longer maintained
Date:      2025-09-05
ID:        RUSTSEC-2025-0057
URL:       https://rustsec.org/advisories/RUSTSEC-2025-0057

Crate:     paste
Version:   1.0.15
Warning:   unmaintained
Title:     paste - no longer maintained
Date:      2024-10-07
ID:        RUSTSEC-2024-0436
URL:       https://rustsec.org/advisories/RUSTSEC-2024-0436

Crate:     unsafe-libyaml
Version:   0.2.11
Warning:   unmaintained
Title:     unsafe-libyaml is unmaintained
Date:      2024-03-25
ID:        RUSTSEC-2024-0449
URL:       https://rustsec.org/advisories/RUSTSEC-2024-0449

Crate:     event-listener
Version:   5.4.1
Warning:   unsound
Title:     `event-listener` allows `!Send` tags to cross thread boundaries via `StackSlot`
Date:      2026-07-13
ID:        RUSTSEC-2026-0221
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0221

Crate:     lru
Version:   0.16.4
Warning:   unsound
Title:     Potential use-after-free due to lack of panic safety in `LruCache::pop()`
Date:      2026-05-12
ID:        RUSTSEC-2026-0253
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0253

Crate:     lru
Version:   0.18.1
Warning:   unsound
Title:     Potential use-after-free due to lack of panic safety in `LruCache::pop()`
Date:      2026-05-12
ID:        RUSTSEC-2026-0253
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0253

Crate:     tokio
Version:   1.53.1
Warning:   unsound
Title:     `AsyncFd::new` and related constructors violate I/O safety
Date:      2026-10-13
ID:        RUSTSEC-2026-0386
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0386

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Use-after-free through `init_using_cdict` and `init_using_ddict`
Date:      2026-10-16
ID:        RUSTSEC-2026-0399
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0399

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Use-after-free of a dictionary after a one-shot call on a context with an open stream
Date:      2026-10-16
ID:        RUSTSEC-2026-0400
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0400

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Out-of-bounds read with an out-of-range `InBuffer::pos`
Date:      2026-10-16
ID:        RUSTSEC-2026-0405
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0405

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Use-after-free with `CParameter::StableInBuffer`
Date:      2026-10-16
ID:        RUSTSEC-2026-0395
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0395

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Use-after-free when changing a multithreaded context with an unfinished frame
Date:      2026-10-16
ID:        RUSTSEC-2026-0406
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0406

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Heap buffer overflow in `CCtx::try_clone` on a multithreaded context
Date:      2026-10-16
ID:        RUSTSEC-2026-0402
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0402

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     `Seekable` reads a NULL or out-of-bounds seek table
Date:      2026-10-16
ID:        RUSTSEC-2026-0396
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0396

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     `OutBuffer::around_pos` exposes uninitialized memory
Date:      2026-10-16
ID:        RUSTSEC-2026-0397
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0397

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Out-of-bounds read in `train_from_buffer` when sample sizes overflow
Date:      2026-10-16
ID:        RUSTSEC-2026-0401
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0401

Crate:     zstd-safe
Version:   7.2.4
Warning:   unsound
Title:     Double free in `DCtx::try_clone`
Date:      2026-10-16
ID:        RUSTSEC-2026-0404
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0404

Crate:     chacha20
Version:   0.10.1
Warning:   yanked

error: 24 vulnerabilities found!
warning: 20 allowed warnings found
```
The master branch still has a bunch of the same findings. I made an upstream issue https://github.com/netdata/netdata/issues/24662
