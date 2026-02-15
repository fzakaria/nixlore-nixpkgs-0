From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: drop packages unmaintained upstream
Date: Sun, 15 Feb 2026 23:05:28 +0000
Message-ID: <490832.c3905353405@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832#issuecomment-3905353405
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unmaintained packages don't pose many problems.

[RFC 180](https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md#motivation) listed a few, though...

Also I tried to check each package for security issues with dependencies. The results are... not encouraging.

* gambit: highest severity is Critical

    ```
    Vulnerability #1: GO-2025-4134
        Unbounded memory consumption in golang.org/x/crypto/ssh
    More info: https://pkg.go.dev/vuln/GO-2025-4134
    Module: golang.org/x/crypto
        Found in: golang.org/x/crypto@v0.14.0
        Fixed in: golang.org/x/crypto@v0.45.0
        Example traces found:
        #1: server/server.go:57:29: server.Server.Start calls ssh.Server.ListenAndServe, which eventually calls ssh.NewServerConn

    Vulnerability #2: GO-2025-3487
        Potential denial of service in golang.org/x/crypto
    More info: https://pkg.go.dev/vuln/GO-2025-3487
    Module: golang.org/x/crypto
        Found in: golang.org/x/crypto@v0.14.0
        Fixed in: golang.org/x/crypto@v0.35.0
        Example traces found:
        #1: server/server.go:57:29: server.Server.Start calls ssh.Server.ListenAndServe, which eventually calls ssh.NewServerConn
        #2: server/server.go:57:29: server.Server.Start calls ssh.Server.ListenAndServe, which eventually calls ssh.Request.Reply

    Vulnerability #3: GO-2024-3321
        Misuse of connection.serverAuthenticate may cause authorization bypass in
        golang.org/x/crypto
    More info: https://pkg.go.dev/vuln/GO-2024-3321
    Module: golang.org/x/crypto
        Found in: golang.org/x/crypto@v0.14.0
        Fixed in: golang.org/x/crypto@v0.31.0
        Example traces found:
        #1: server/server.go:57:29: server.Server.Start calls ssh.Server.ListenAndServe, which eventually calls ssh.NewServerConn

    Vulnerability #4: GO-2023-2402
        Man-in-the-middle attacker can compromise integrity of secure channel in
        golang.org/x/crypto
    More info: https://pkg.go.dev/vuln/GO-2023-2402
    Module: golang.org/x/crypto
        Found in: golang.org/x/crypto@v0.14.0
        Fixed in: golang.org/x/crypto@v0.17.0
        Example traces found:
        #1: server/server.go:57:29: server.Server.Start calls ssh.Server.ListenAndServe, which eventually calls ssh.NewServerConn
        #2: server/server.go:57:29: server.Server.Start calls ssh.Server.ListenAndServe, which eventually calls ssh.Request.Reply
    ```
* gobang: highest severity is Critical

    ```
    Crate:     chrono
    Version:   0.4.19
    Title:     Potential segfault in `localtime_r` invocations
    Date:      2020-11-10
    ID:        RUSTSEC-2020-0159
    URL:       https://rustsec.org/advisories/RUSTSEC-2020-0159
    Solution:  Upgrade to >=0.4.20
    Dependency tree:
    chrono 0.4.19
    ├── sqlx-core 0.5.7
    │   ├── sqlx-macros 0.5.7
    │   │   └── sqlx 0.5.7
    │   │       └── gobang 0.1.0-alpha.5
    │   └── sqlx 0.5.7
    ├── simple_asn1 0.5.4
    │   └── rsa 0.4.1
    │       └── sqlx-core 0.5.7
    ├── plist 1.2.1
    │   └── syntect 4.6.0
    │       └── gobang 0.1.0-alpha.5
    ├── gobang 0.1.0-alpha.5
    └── database-tree 0.1.0-alpha.5
        └── gobang 0.1.0-alpha.5

    Crate:     idna
    Version:   0.2.3
    Title:     `idna` accepts Punycode labels that do not produce any non-ASCII when decoded
    Date:      2024-12-09
    ID:        RUSTSEC-2024-0421
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0421
    Solution:  Upgrade to >=1.0.0
    Dependency tree:
    idna 0.2.3
    └── url 2.2.2
        ├── sqlx-macros 0.5.7
        │   └── sqlx 0.5.7
        │       └── gobang 0.1.0-alpha.5
        └── sqlx-core 0.5.7
            ├── sqlx-macros 0.5.7
            └── sqlx 0.5.7

    Crate:     libsqlite3-sys
    Version:   0.22.2
    Title:     `libsqlite3-sys` via C SQLite CVE-2022-35737
    Date:      2022-08-03
    ID:        RUSTSEC-2022-0090
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0090
    Severity:  7.5 (high)
    Solution:  Upgrade to >=0.25.1
    Dependency tree:
    libsqlite3-sys 0.22.2
    └── sqlx-core 0.5.7
        ├── sqlx-macros 0.5.7
        │   └── sqlx 0.5.7
        │       └── gobang 0.1.0-alpha.5
        └── sqlx 0.5.7

    Crate:     mio
    Version:   0.7.13
    Title:     Tokens for named pipes may be delivered after deregistration
    Date:      2024-03-04
    ID:        RUSTSEC-2024-0019
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0019
    Solution:  Upgrade to >=0.8.11
    Dependency tree:
    mio 0.7.13
    ├── tokio 1.11.0
    │   ├── tokio-stream 0.1.7
    │   │   └── sqlx-core 0.5.7
    │   │       ├── sqlx-macros 0.5.7
    │   │       │   └── sqlx 0.5.7
    │   │       │       └── gobang 0.1.0-alpha.5
    │   │       └── sqlx 0.5.7
    │   ├── tokio-rustls 0.22.0
    │   │   └── sqlx-rt 0.5.7
    │   │       ├── sqlx-macros 0.5.7
    │   │       └── sqlx-core 0.5.7
    │   ├── sqlx-rt 0.5.7
    │   └── gobang 0.1.0-alpha.5
    ├── signal-hook-mio 0.2.1
    │   └── crossterm 0.20.0
    │       └── gobang 0.1.0-alpha.5
    ├── signal-hook 0.1.17
    │   └── crossterm 0.19.0
    │       └── tui 0.15.0
    │           └── gobang 0.1.0-alpha.5
    ├── crossterm 0.20.0
    └── crossterm 0.19.0

    Crate:     regex
    Version:   1.5.4
    Title:     Regexes with large repetitions on empty sub-expressions take a very long time to parse
    Date:      2022-03-08
    ID:        RUSTSEC-2022-0013
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0013
    Severity:  7.5 (high)
    Solution:  Upgrade to >=1.5.5
    Dependency tree:
    regex 1.5.4
    ├── sqlformat 0.1.6
    │   └── sqlx-core 0.5.7
    │       ├── sqlx-macros 0.5.7
    │       │   └── sqlx 0.5.7
    │       │       └── gobang 0.1.0-alpha.5
    │       └── sqlx 0.5.7
    ├── pem 0.8.3
    │   └── rsa 0.4.1
    │       └── sqlx-core 0.5.7
    └── fancy-regex 0.7.1
        └── syntect 4.6.0
            └── gobang 0.1.0-alpha.5

    Crate:     ring
    Version:   0.16.20
    Title:     Some AES functions may panic when overflow checking is enabled.
    Date:      2025-03-06
    ID:        RUSTSEC-2025-0009
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0009
    Solution:  Upgrade to >=0.17.12
    Dependency tree:
    ring 0.16.20
    ├── webpki 0.21.4
    │   ├── webpki-roots 0.21.1
    │   │   └── sqlx-core 0.5.7
    │   │       ├── sqlx-macros 0.5.7
    │   │       │   └── sqlx 0.5.7
    │   │       │       └── gobang 0.1.0-alpha.5
    │   │       └── sqlx 0.5.7
    │   ├── tokio-rustls 0.22.0
    │   │   └── sqlx-rt 0.5.7
    │   │       ├── sqlx-macros 0.5.7
    │   │       └── sqlx-core 0.5.7
    │   ├── sqlx-core 0.5.7
    │   └── rustls 0.19.1
    │       ├── tokio-rustls 0.22.0
    │       └── sqlx-core 0.5.7
    ├── sct 0.6.1
    │   └── rustls 0.19.1
    └── rustls 0.19.1

    Crate:     rsa
    Version:   0.4.1
    Title:     Marvin Attack: potential key recovery through timing sidechannels
    Date:      2023-11-22
    ID:        RUSTSEC-2023-0071
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0071
    Severity:  5.9 (medium)
    Solution:  No fixed upgrade is available!
    Dependency tree:
    rsa 0.4.1
    └── sqlx-core 0.5.7
        ├── sqlx-macros 0.5.7
        │   └── sqlx 0.5.7
        │       └── gobang 0.1.0-alpha.5
        └── sqlx 0.5.7

    Crate:     rustls
    Version:   0.19.1
    Title:     `rustls::ConnectionCommon::complete_io` could fall into an infinite loop based on network input
    Date:      2024-04-19
    ID:        RUSTSEC-2024-0336
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0336
    Severity:  7.5 (high)
    Solution:  Upgrade to >=0.23.5 OR >=0.22.4, <0.23.0 OR >=0.21.11, <0.22.0
    Dependency tree:
    rustls 0.19.1
    ├── tokio-rustls 0.22.0
    │   └── sqlx-rt 0.5.7
    │       ├── sqlx-macros 0.5.7
    │       │   └── sqlx 0.5.7
    │       │       └── gobang 0.1.0-alpha.5
    │       └── sqlx-core 0.5.7
    │           ├── sqlx-macros 0.5.7
    │           └── sqlx 0.5.7
    └── sqlx-core 0.5.7

    Crate:     sqlx
    Version:   0.5.7
    Title:     Binary Protocol Misinterpretation caused by Truncating or Overflowing Casts
    Date:      2024-08-15
    ID:        RUSTSEC-2024-0363
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0363
    Solution:  Upgrade to >=0.8.1
    Dependency tree:
    sqlx 0.5.7
    └── gobang 0.1.0-alpha.5

    Crate:     time
    Version:   0.1.43
    Title:     Potential segfault in the time crate
    Date:      2020-11-18
    ID:        RUSTSEC-2020-0071
    URL:       https://rustsec.org/advisories/RUSTSEC-2020-0071
    Severity:  6.2 (medium)
    Solution:  Upgrade to >=0.2.23
    Dependency tree:
    time 0.1.43
    └── chrono 0.4.19
        ├── sqlx-core 0.5.7
        │   ├── sqlx-macros 0.5.7
        │   │   └── sqlx 0.5.7
        │   │       └── gobang 0.1.0-alpha.5
        │   └── sqlx 0.5.7
        ├── simple_asn1 0.5.4
        │   └── rsa 0.4.1
        │       └── sqlx-core 0.5.7
        ├── plist 1.2.1
        │   └── syntect 4.6.0
        │       └── gobang 0.1.0-alpha.5
        ├── gobang 0.1.0-alpha.5
        └── database-tree 0.1.0-alpha.5
            └── gobang 0.1.0-alpha.5

    Crate:     tokio
    Version:   1.11.0
    Title:     Data race when sending and receiving after closing a `oneshot` channel
    Date:      2021-11-16
    ID:        RUSTSEC-2021-0124
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0124
    Solution:  Upgrade to >=1.8.4, <1.9.0 OR >=1.13.1
    Dependency tree:
    tokio 1.11.0
    ├── tokio-stream 0.1.7
    │   └── sqlx-core 0.5.7
    │       ├── sqlx-macros 0.5.7
    │       │   └── sqlx 0.5.7
    │       │       └── gobang 0.1.0-alpha.5
    │       └── sqlx 0.5.7
    ├── tokio-rustls 0.22.0
    │   └── sqlx-rt 0.5.7
    │       ├── sqlx-macros 0.5.7
    │       └── sqlx-core 0.5.7
    ├── sqlx-rt 0.5.7
    └── gobang 0.1.0-alpha.5

    Crate:     tokio
    Version:   1.11.0
    Title:     reject_remote_clients Configuration corruption
    Date:      2023-01-04
    ID:        RUSTSEC-2023-0001
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0001
    Solution:  Upgrade to >=1.18.4, <1.19.0 OR >=1.20.3, <1.21.0 OR >=1.23.1

    Crate:     webpki
    Version:   0.21.4
    Title:     webpki: CPU denial of service in certificate path building
    Date:      2023-08-22
    ID:        RUSTSEC-2023-0052
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0052
    Severity:  7.5 (high)
    Solution:  Upgrade to >=0.22.2
    Dependency tree:
    webpki 0.21.4
    ├── webpki-roots 0.21.1
    │   └── sqlx-core 0.5.7
    │       ├── sqlx-macros 0.5.7
    │       │   └── sqlx 0.5.7
    │       │       └── gobang 0.1.0-alpha.5
    │       └── sqlx 0.5.7
    ├── tokio-rustls 0.22.0
    │   └── sqlx-rt 0.5.7
    │       ├── sqlx-macros 0.5.7
    │       └── sqlx-core 0.5.7
    ├── sqlx-core 0.5.7
    └── rustls 0.19.1
        ├── tokio-rustls 0.22.0
        └── sqlx-core 0.5.7

    Crate:     whoami
    Version:   1.1.2
    Title:     Stack buffer overflow with whoami on several Unix platforms
    Date:      2024-02-28
    ID:        RUSTSEC-2024-0020
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0020
    Solution:  Upgrade to >=1.5.0
    Dependency tree:
    whoami 1.1.2
    └── sqlx-core 0.5.7
        ├── sqlx-macros 0.5.7
        │   └── sqlx 0.5.7
        │       └── gobang 0.1.0-alpha.5
        └── sqlx 0.5.7

    Crate:     zeroize_derive
    Version:   1.1.0
    Title:     `#[zeroize(drop)]` doesn't implement `Drop` for `enum`s
    Date:      2021-09-24
    ID:        RUSTSEC-2021-0115
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0115
    Solution:  Upgrade to >=1.1.1
    Dependency tree:
    zeroize_derive 1.1.0
    └── zeroize 1.3.0
        ├── rsa 0.4.1
        │   └── sqlx-core 0.5.7
        │       ├── sqlx-macros 0.5.7
        │       │   └── sqlx 0.5.7
        │       │       └── gobang 0.1.0-alpha.5
        │       └── sqlx 0.5.7
        └── num-bigint-dig 0.7.0
            └── rsa 0.4.1

    Crate:     adler
    Version:   1.0.2
    Warning:   unmaintained
    Title:     adler crate is unmaintained, use adler2 instead
    Date:      2025-09-05
    ID:        RUSTSEC-2025-0056
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0056
    Dependency tree:
    adler 1.0.2
    └── miniz_oxide 0.4.4
        └── flate2 1.0.21
            └── syntect 4.6.0
                └── gobang 0.1.0-alpha.5

    Crate:     ansi_term
    Version:   0.11.0
    Warning:   unmaintained
    Title:     ansi_term is Unmaintained
    Date:      2021-08-18
    ID:        RUSTSEC-2021-0139
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0139
    Dependency tree:
    ansi_term 0.11.0
    └── clap 2.33.3
        ├── structopt 0.3.22
        │   └── gobang 0.1.0-alpha.5
        └── gobang 0.1.0-alpha.5

    Crate:     ansi_term
    Version:   0.12.1
    Warning:   unmaintained
    Title:     ansi_term is Unmaintained
    Date:      2021-08-18
    ID:        RUSTSEC-2021-0139
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0139
    Dependency tree:
    ansi_term 0.12.1
    └── pretty_assertions 1.0.0
        └── gobang 0.1.0-alpha.5

    Crate:     atty
    Version:   0.2.14
    Warning:   unmaintained
    Title:     `atty` is unmaintained
    Date:      2024-09-25
    ID:        RUSTSEC-2024-0375
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0375
    Dependency tree:
    atty 0.2.14
    └── clap 2.33.3
        ├── structopt 0.3.22
        │   └── gobang 0.1.0-alpha.5
        └── gobang 0.1.0-alpha.5

    Crate:     bincode
    Version:   1.3.3
    Warning:   unmaintained
    Title:     Bincode is unmaintained
    Date:      2025-12-16
    ID:        RUSTSEC-2025-0141
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0141
    Dependency tree:
    bincode 1.3.3
    └── syntect 4.6.0
        └── gobang 0.1.0-alpha.5

    Crate:     dotenv
    Version:   0.15.0
    Warning:   unmaintained
    Title:     dotenv is Unmaintained
    Date:      2021-12-24
    ID:        RUSTSEC-2021-0141
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0141
    Dependency tree:
    dotenv 0.15.0
    └── sqlx-macros 0.5.7
        └── sqlx 0.5.7
            └── gobang 0.1.0-alpha.5

    Crate:     instant
    Version:   0.1.9
    Warning:   unmaintained
    Title:     `instant` is unmaintained
    Date:      2024-09-01
    ID:        RUSTSEC-2024-0384
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0384
    Dependency tree:
    instant 0.1.9
    ├── parking_lot_core 0.8.3
    │   └── parking_lot 0.11.1
    │       ├── tokio 1.11.0
    │       │   ├── tokio-stream 0.1.7
    │       │   │   └── sqlx-core 0.5.7
    │       │   │       ├── sqlx-macros 0.5.7
    │       │   │       │   └── sqlx 0.5.7
    │       │   │       │       └── gobang 0.1.0-alpha.5
    │       │   │       └── sqlx 0.5.7
    │       │   ├── tokio-rustls 0.22.0
    │       │   │   └── sqlx-rt 0.5.7
    │       │   │       ├── sqlx-macros 0.5.7
    │       │   │       └── sqlx-core 0.5.7
    │       │   ├── sqlx-rt 0.5.7
    │       │   └── gobang 0.1.0-alpha.5
    │       ├── sqlx-core 0.5.7
    │       ├── futures-intrusive 0.4.0
    │       │   └── sqlx-core 0.5.7
    │       ├── crossterm 0.20.0
    │       │   └── gobang 0.1.0-alpha.5
    │       └── crossterm 0.19.0
    │           └── tui 0.15.0
    │               └── gobang 0.1.0-alpha.5
    └── parking_lot 0.11.1

    Crate:     proc-macro-error
    Version:   1.0.4
    Warning:   unmaintained
    Title:     proc-macro-error is unmaintained
    Date:      2024-09-01
    ID:        RUSTSEC-2024-0370
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0370
    Dependency tree:
    proc-macro-error 1.0.4
    └── structopt-derive 0.4.15
        └── structopt 0.3.22
            └── gobang 0.1.0-alpha.5

    Crate:     ring
    Version:   0.16.20
    Warning:   unmaintained
    Title:     Versions of *ring* prior to 0.17 are unmaintained.
    Date:      2025-03-05
    ID:        RUSTSEC-2025-0010
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0010

    Crate:     safemem
    Version:   0.3.3
    Warning:   unmaintained
    Title:     safemem is unmaintained
    Date:      2023-02-14
    ID:        RUSTSEC-2023-0081
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0081
    Dependency tree:
    safemem 0.3.3
    └── line-wrap 0.1.1
        └── plist 1.2.1
            └── syntect 4.6.0
                └── gobang 0.1.0-alpha.5

    Crate:     tui
    Version:   0.15.0
    Warning:   unmaintained
    Title:     `tui` is unmaintained; use `ratatui` instead
    Date:      2023-08-07
    ID:        RUSTSEC-2023-0049
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0049
    Dependency tree:
    tui 0.15.0
    └── gobang 0.1.0-alpha.5

    Crate:     yaml-rust
    Version:   0.4.5
    Warning:   unmaintained
    Title:     yaml-rust is unmaintained.
    Date:      2024-03-20
    ID:        RUSTSEC-2024-0320
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0320
    Dependency tree:
    yaml-rust 0.4.5
    └── syntect 4.6.0
        └── gobang 0.1.0-alpha.5

    Crate:     atty
    Version:   0.2.14
    Warning:   unsound
    Title:     Potential unaligned read
    Date:      2021-07-04
    ID:        RUSTSEC-2021-0145
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0145

    Crate:     bumpalo
    Version:   3.7.0
    Warning:   unsound
    Title:     Use-after-free due to a lifetime error in `Vec::into_iter()`
    Date:      2022-01-14
    ID:        RUSTSEC-2022-0078
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0078
    Dependency tree:
    bumpalo 3.7.0
    └── wasm-bindgen-backend 0.2.74
        └── wasm-bindgen-macro-support 0.2.74
            └── wasm-bindgen-macro 0.2.74
                └── wasm-bindgen 0.2.74
                    ├── whoami 1.1.2
                    │   └── sqlx-core 0.5.7
                    │       ├── sqlx-macros 0.5.7
                    │       │   └── sqlx 0.5.7
                    │       │       └── gobang 0.1.0-alpha.5
                    │       └── sqlx 0.5.7
                    ├── web-sys 0.3.51
                    │   ├── whoami 1.1.2
                    │   └── ring 0.16.20
                    │       ├── webpki 0.21.4
                    │       │   ├── webpki-roots 0.21.1
                    │       │   │   └── sqlx-core 0.5.7
                    │       │   ├── tokio-rustls 0.22.0
                    │       │   │   └── sqlx-rt 0.5.7
                    │       │   │       ├── sqlx-macros 0.5.7
                    │       │   │       └── sqlx-core 0.5.7
                    │       │   ├── sqlx-core 0.5.7
                    │       │   └── rustls 0.19.1
                    │       │       ├── tokio-rustls 0.22.0
                    │       │       └── sqlx-core 0.5.7
                    │       ├── sct 0.6.1
                    │       │   └── rustls 0.19.1
                    │       └── rustls 0.19.1
                    └── js-sys 0.3.51
                        └── web-sys 0.3.51

    Crate:     crossbeam-utils
    Version:   0.8.5
    Warning:   unsound
    Title:     Unsoundness of AtomicCell<*64> arithmetics on 32-bit targets that support Atomic*64
    Date:      2022-02-05
    ID:        RUSTSEC-2022-0041
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0041
    Dependency tree:
    crossbeam-utils 0.8.5
    ├── sqlx-core 0.5.7
    │   ├── sqlx-macros 0.5.7
    │   │   └── sqlx 0.5.7
    │   │       └── gobang 0.1.0-alpha.5
    │   └── sqlx 0.5.7
    ├── crossbeam-queue 0.3.2
    │   └── sqlx-core 0.5.7
    └── crossbeam-channel 0.5.1
        └── sqlx-core 0.5.7

    Crate:     lexical-core
    Version:   0.7.6
    Warning:   unsound
    Title:     Multiple soundness issues
    Date:      2023-09-03
    ID:        RUSTSEC-2023-0086
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0086
    Dependency tree:
    lexical-core 0.7.6
    └── nom 6.1.2
        └── sqlformat 0.1.6
            └── sqlx-core 0.5.7
                ├── sqlx-macros 0.5.7
                │   └── sqlx 0.5.7
                │       └── gobang 0.1.0-alpha.5
                └── sqlx 0.5.7

    Crate:     tokio
    Version:   1.11.0
    Warning:   unsound
    Title:     `tokio::io::ReadHalf<T>::unsplit` is Unsound
    Date:      2023-01-11
    ID:        RUSTSEC-2023-0005
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0005

    Crate:     tokio
    Version:   1.11.0
    Warning:   unsound
    Title:     Broadcast channel calls clone in parallel, but does not require `Sync`
    Date:      2025-04-07
    ID:        RUSTSEC-2025-0023
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0023

    Crate:     ahash
    Version:   0.7.4
    Warning:   yanked
    Dependency tree:
    ahash 0.7.4
    ├── sqlx-core 0.5.7
    │   ├── sqlx-macros 0.5.7
    │   │   └── sqlx 0.5.7
    │   │       └── gobang 0.1.0-alpha.5
    │   └── sqlx 0.5.7
    └── hashbrown 0.11.2
        ├── indexmap 1.7.0
        │   ├── serde_json 1.0.64
        │   │   ├── syntect 4.6.0
        │   │   │   └── gobang 0.1.0-alpha.5
        │   │   ├── sqlx-macros 0.5.7
        │   │   ├── sqlx-core 0.5.7
        │   │   └── gobang 0.1.0-alpha.5
        │   └── plist 1.2.1
        │       └── syntect 4.6.0
        └── hashlink 0.7.0
            └── sqlx-core 0.5.7

    Crate:     crossbeam-channel
    Version:   0.5.1
    Warning:   yanked
    Dependency tree:
    crossbeam-channel 0.5.1
    └── sqlx-core 0.5.7
        ├── sqlx-macros 0.5.7
        │   └── sqlx 0.5.7
        │       └── gobang 0.1.0-alpha.5
        └── sqlx 0.5.7

    Crate:     crossbeam-utils
    Version:   0.8.5
    Warning:   yanked

    Crate:     futures-util
    Version:   0.3.15
    Warning:   yanked
    Dependency tree:
    futures-util 0.3.15
    ├── sqlx-core 0.5.7
    │   ├── sqlx-macros 0.5.7
    │   │   └── sqlx 0.5.7
    │   │       └── gobang 0.1.0-alpha.5
    │   └── sqlx 0.5.7
    ├── futures-executor 0.3.15
    │   └── futures 0.3.15
    │       ├── sqlx-macros 0.5.7
    │       └── gobang 0.1.0-alpha.5
    └── futures 0.3.15

    Crate:     zeroize_derive
    Version:   1.1.0
    Warning:   yanked

    error: 15 vulnerabilities found!
    warning: 23 allowed warnings found
    ```
* gradescope-submit: I don't know how to check OCaml for vulns (and didn't bother trying to figure it out :) ).
* grid_engine: Highest severity is Critical

    ```
    Crate:     bzip2
    Version:   0.4.3
    Title:     bzip2 Denial of Service (DoS)
    Date:      2023-01-09
    ID:        RUSTSEC-2023-0004
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0004
    Solution:  Upgrade to >=0.4.4
    Dependency tree:
    bzip2 0.4.3
    └── zip 0.5.13
        └── common 0.1.0
            ├── server 0.1.0
            └── client 0.1.0

    Crate:     chrono
    Version:   0.4.19
    Title:     Potential segfault in `localtime_r` invocations
    Date:      2020-11-10
    ID:        RUSTSEC-2020-0159
    URL:       https://rustsec.org/advisories/RUSTSEC-2020-0159
    Solution:  Upgrade to >=0.4.20
    Dependency tree:
    chrono 0.4.19
    └── simple_asn1 0.5.3
        └── rsa 0.4.0
            └── client 0.1.0

    Crate:     crossbeam-deque
    Version:   0.8.0
    Title:     Data race in crossbeam-deque
    Date:      2021-07-30
    ID:        RUSTSEC-2021-0093
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0093
    Severity:  9.8 (critical)
    Solution:  Upgrade to >=0.7.4, <0.8.0 OR >=0.8.1
    Dependency tree:
    crossbeam-deque 0.8.0
    ├── rayon-core 1.9.1
    │   └── rayon 1.5.1
    │       ├── rapier3d 0.8.0
    │       │   └── common 0.1.0
    │       │       ├── server 0.1.0
    │       │       └── client 0.1.0
    │       ├── legion 0.4.0
    │       │   ├── common 0.1.0
    │       │   └── client 0.1.0
    │       ├── criterion 0.3.4
    │       │   └── common 0.1.0
    │       └── common 0.1.0
    ├── rayon 1.5.1
    └── crossbeam 0.8.1
        ├── rapier3d 0.8.0
        └── mio-misc 1.2.1
            └── winit 0.25.0
                ├── egui_winit_platform 0.8.0
                │   └── client 0.1.0
                └── client 0.1.0

    Crate:     mio
    Version:   0.7.11
    Title:     Tokens for named pipes may be delivered after deregistration
    Date:      2024-03-04
    ID:        RUSTSEC-2024-0019
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0019
    Solution:  Upgrade to >=0.8.11
    Dependency tree:
    mio 0.7.11
    ├── winit 0.25.0
    │   ├── egui_winit_platform 0.8.0
    │   │   └── client 0.1.0
    │   └── client 0.1.0
    └── mio-misc 1.2.1
        └── winit 0.25.0

    Crate:     nalgebra
    Version:   0.26.2
    Title:     VecStorage Deserialize Allows Violation of Length Invariant
    Date:      2021-06-06
    ID:        RUSTSEC-2021-0070
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0070
    Solution:  Upgrade to >=0.27.1
    Dependency tree:
    nalgebra 0.26.2
    ├── rapier3d 0.8.0
    │   └── common 0.1.0
    │       ├── server 0.1.0
    │       └── client 0.1.0
    ├── parry3d 0.4.2
    │   └── rapier3d 0.8.0
    ├── common 0.1.0
    └── client 0.1.0

    Crate:     nix
    Version:   0.18.0
    Title:     Out-of-bounds write in nix::unistd::getgrouplist
    Date:      2021-09-27
    ID:        RUSTSEC-2021-0119
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0119
    Solution:  Upgrade to ^0.20.2 OR ^0.21.2 OR ^0.22.2 OR >=0.23.0
    Dependency tree:
    nix 0.18.0
    ├── smithay-client-toolkit 0.12.3
    │   └── winit 0.25.0
    │       ├── egui_winit_platform 0.8.0
    │       │   └── client 0.1.0
    │       └── client 0.1.0
    └── calloop 0.6.5
        └── smithay-client-toolkit 0.12.3

    Crate:     nix
    Version:   0.20.0
    Title:     Out-of-bounds write in nix::unistd::getgrouplist
    Date:      2021-09-27
    ID:        RUSTSEC-2021-0119
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0119
    Solution:  Upgrade to ^0.20.2 OR ^0.21.2 OR ^0.22.2 OR >=0.23.0
    Dependency tree:
    nix 0.20.0
    ├── wayland-cursor 0.28.5
    │   └── smithay-client-toolkit 0.12.3
    │       └── winit 0.25.0
    │           ├── egui_winit_platform 0.8.0
    │           │   └── client 0.1.0
    │           └── client 0.1.0
    ├── wayland-commons 0.28.5
    │   ├── wayland-protocols 0.28.5
    │   │   └── smithay-client-toolkit 0.12.3
    │   └── wayland-client 0.28.5
    │       ├── winit 0.25.0
    │       ├── wayland-protocols 0.28.5
    │       ├── wayland-cursor 0.28.5
    │       └── smithay-client-toolkit 0.12.3
    ├── wayland-client 0.28.5
    └── pprof 0.4.3
        └── common 0.1.0
            ├── server 0.1.0
            └── client 0.1.0

    Crate:     regex
    Version:   1.5.4
    Title:     Regexes with large repetitions on empty sub-expressions take a very long time to parse
    Date:      2022-03-08
    ID:        RUSTSEC-2022-0013
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0013
    Severity:  7.5 (high)
    Solution:  Upgrade to >=1.5.5
    Dependency tree:
    regex 1.5.4
    ├── pem 0.8.3
    │   └── rsa 0.4.0
    │       └── client 0.1.0
    ├── env_logger 0.8.4
    │   ├── server 0.1.0
    │   └── client 0.1.0
    └── criterion 0.3.4
        └── common 0.1.0
            ├── server 0.1.0
            └── client 0.1.0

    Crate:     remove_dir_all
    Version:   0.5.3
    Title:     Race Condition Enabling Link Following and Time-of-check Time-of-use (TOCTOU)
    Date:      2023-02-24
    ID:        RUSTSEC-2023-0018
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0018
    Solution:  Upgrade to >=0.8.0
    Dependency tree:
    remove_dir_all 0.5.3
    └── tempfile 3.2.0
        ├── pprof 0.4.3
        │   └── common 0.1.0
        │       ├── server 0.1.0
        │       └── client 0.1.0
        └── common 0.1.0

    Crate:     rsa
    Version:   0.4.0
    Title:     Marvin Attack: potential key recovery through timing sidechannels
    Date:      2023-11-22
    ID:        RUSTSEC-2023-0071
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0071
    Severity:  5.9 (medium)
    Solution:  No fixed upgrade is available!
    Dependency tree:
    rsa 0.4.0
    └── client 0.1.0

    Crate:     time
    Version:   0.1.43
    Title:     Potential segfault in the time crate
    Date:      2020-11-18
    ID:        RUSTSEC-2020-0071
    URL:       https://rustsec.org/advisories/RUSTSEC-2020-0071
    Severity:  6.2 (medium)
    Solution:  Upgrade to >=0.2.23
    Dependency tree:
    time 0.1.43
    └── zip 0.5.13
        └── common 0.1.0
            ├── server 0.1.0
            └── client 0.1.0

    Crate:     zeroize_derive
    Version:   1.1.0
    Title:     `#[zeroize(drop)]` doesn't implement `Drop` for `enum`s
    Date:      2021-09-24
    ID:        RUSTSEC-2021-0115
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0115
    Solution:  Upgrade to >=1.1.1
    Dependency tree:
    zeroize_derive 1.1.0
    └── zeroize 1.3.0
        ├── rsa 0.4.0
        │   └── client 0.1.0
        └── num-bigint-dig 0.7.0
            └── rsa 0.4.0

    Crate:     adler
    Version:   1.0.2
    Warning:   unmaintained
    Title:     adler crate is unmaintained, use adler2 instead
    Date:      2025-09-05
    ID:        RUSTSEC-2025-0056
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0056
    Dependency tree:
    adler 1.0.2
    └── miniz_oxide 0.4.4
        ├── flate2 1.0.20
        │   ├── zip 0.5.13
        │   │   └── common 0.1.0
        │   │       ├── server 0.1.0
        │   │       └── client 0.1.0
        │   └── common 0.1.0
        └── backtrace 0.3.60
            └── pprof 0.4.3
                └── common 0.1.0

    Crate:     atty
    Version:   0.2.14
    Warning:   unmaintained
    Title:     `atty` is unmaintained
    Date:      2024-09-25
    ID:        RUSTSEC-2024-0375
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0375
    Dependency tree:
    atty 0.2.14
    ├── inferno 0.10.6
    │   └── pprof 0.4.3
    │       └── common 0.1.0
    │           ├── server 0.1.0
    │           └── client 0.1.0
    ├── env_logger 0.8.4
    │   ├── server 0.1.0
    │   └── client 0.1.0
    └── criterion 0.3.4
        └── common 0.1.0

    Crate:     derivative
    Version:   2.2.0
    Warning:   unmaintained
    Title:     `derivative` is unmaintained; consider using an alternative
    Date:      2024-06-26
    ID:        RUSTSEC-2024-0388
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0388
    Dependency tree:
    derivative 2.2.0
    └── num_enum 0.5.1
        └── ndk 0.3.0
            ├── winit 0.25.0
            │   ├── egui_winit_platform 0.8.0
            │   │   └── client 0.1.0
            │   └── client 0.1.0
            └── ndk-glue 0.3.0
                └── winit 0.25.0

    Crate:     fxhash
    Version:   0.2.1
    Warning:   unmaintained
    Title:     fxhash - no longer maintained
    Date:      2025-09-05
    ID:        RUSTSEC-2025-0057
    URL:       https://rustsec.org/advisories/RUSTSEC-2025-0057
    Dependency tree:
    fxhash 0.2.1
    ├── wgpu-core 0.8.1
    │   └── wgpu 0.8.1
    │       ├── egui_wgpu_backend 0.8.0
    │       │   └── client 0.1.0
    │       └── client 0.1.0
    ├── naga 0.4.2
    │   ├── wgpu-core 0.8.1
    │   ├── wgpu 0.8.1
    │   ├── gfx-hal 0.8.0
    │   │   ├── wgpu-core 0.8.1
    │   │   ├── gfx-backend-vulkan 0.8.0
    │   │   │   └── wgpu-core 0.8.1
    │   │   ├── gfx-backend-metal 0.8.2
    │   │   │   └── wgpu-core 0.8.1
    │   │   ├── gfx-backend-gl 0.8.1
    │   │   │   └── wgpu-core 0.8.1
    │   │   ├── gfx-backend-empty 0.8.0
    │   │   │   └── wgpu-core 0.8.1
    │   │   ├── gfx-backend-dx12 0.8.0
    │   │   │   └── wgpu-core 0.8.1
    │   │   ├── gfx-backend-dx11 0.8.0
    │   │   │   └── wgpu-core 0.8.1
    │   │   └── gfx-auxil 0.9.0
    │   │       ├── gfx-backend-dx12 0.8.0
    │   │       └── gfx-backend-dx11 0.8.0
    │   ├── gfx-backend-vulkan 0.8.0
    │   ├── gfx-backend-metal 0.8.2
    │   └── gfx-backend-gl 0.8.1
    ├── gfx-backend-metal 0.8.2
    ├── gfx-backend-gl 0.8.1
    └── gfx-auxil 0.9.0

    Crate:     instant
    Version:   0.1.9
    Warning:   unmaintained
    Title:     `instant` is unmaintained
    Date:      2024-09-01
    ID:        RUSTSEC-2024-0384
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0384
    Dependency tree:
    instant 0.1.9
    ├── winit 0.25.0
    │   ├── egui_winit_platform 0.8.0
    │   │   └── client 0.1.0
    │   └── client 0.1.0
    ├── rapier3d 0.8.0
    │   └── common 0.1.0
    │       ├── server 0.1.0
    │       └── client 0.1.0
    ├── parking_lot_core 0.8.3
    │   └── parking_lot 0.11.1
    │       ├── winit 0.25.0
    │       ├── wgpu-core 0.8.1
    │       │   └── wgpu 0.8.1
    │       │       ├── egui_wgpu_backend 0.8.0
    │       │       │   └── client 0.1.0
    │       │       └── client 0.1.0
    │       ├── wgpu 0.8.1
    │       ├── pprof 0.4.3
    │       │   └── common 0.1.0
    │       ├── legion 0.4.0
    │       │   ├── common 0.1.0
    │       │   └── client 0.1.0
    │       ├── gfx-backend-vulkan 0.8.0
    │       │   └── wgpu-core 0.8.1
    │       ├── gfx-backend-metal 0.8.2
    │       │   └── wgpu-core 0.8.1
    │       ├── gfx-backend-gl 0.8.1
    │       │   └── wgpu-core 0.8.1
    │       ├── gfx-backend-dx12 0.8.0
    │       │   └── wgpu-core 0.8.1
    │       └── gfx-backend-dx11 0.8.0
    │           └── wgpu-core 0.8.1
    └── parking_lot 0.11.1

    Crate:     memmap
    Version:   0.7.0
    Warning:   unmaintained
    Title:     memmap is unmaintained
    Date:      2020-12-02
    ID:        RUSTSEC-2020-0077
    URL:       https://rustsec.org/advisories/RUSTSEC-2020-0077
    Dependency tree:
    memmap 0.7.0
    └── symbolic-common 8.2.0
        └── symbolic-demangle 8.2.0
            └── pprof 0.4.3
                └── common 0.1.0
                    ├── server 0.1.0
                    └── client 0.1.0

    Crate:     paste
    Version:   1.0.5
    Warning:   unmaintained
    Title:     paste - no longer maintained
    Date:      2024-10-07
    ID:        RUSTSEC-2024-0436
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0436
    Dependency tree:
    paste 1.0.5
    ├── simba 0.4.0
    │   ├── rapier3d 0.8.0
    │   │   └── common 0.1.0
    │   │       ├── server 0.1.0
    │   │       └── client 0.1.0
    │   ├── parry3d 0.4.2
    │   │   └── rapier3d 0.8.0
    │   └── nalgebra 0.26.2
    │       ├── rapier3d 0.8.0
    │       ├── parry3d 0.4.2
    │       ├── common 0.1.0
    │       └── client 0.1.0
    └── legion 0.4.0
        ├── common 0.1.0
        └── client 0.1.0

    Crate:     rusttype
    Version:   0.9.2
    Warning:   unmaintained
    Title:     rusttype is Unmaintained
    Date:      2021-04-01
    ID:        RUSTSEC-2021-0140
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0140
    Dependency tree:
    rusttype 0.9.2
    ├── epaint 0.12.0
    │   └── egui 0.12.0
    │       ├── epi 0.12.0
    │       │   └── egui_wgpu_backend 0.8.0
    │       │       └── client 0.1.0
    │       ├── egui_winit_platform 0.8.0
    │       │   └── client 0.1.0
    │       └── client 0.1.0
    └── andrew 0.3.1
        └── smithay-client-toolkit 0.12.3
            └── winit 0.25.0
                ├── egui_winit_platform 0.8.0
                └── client 0.1.0

    Crate:     serde_cbor
    Version:   0.11.1
    Warning:   unmaintained
    Title:     serde_cbor is unmaintained
    Date:      2021-08-15
    ID:        RUSTSEC-2021-0127
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0127
    Dependency tree:
    serde_cbor 0.11.1
    ├── criterion 0.3.4
    │   └── common 0.1.0
    │       ├── server 0.1.0
    │       └── client 0.1.0
    └── common 0.1.0

    Crate:     spirv_headers
    Version:   1.5.0
    Warning:   unmaintained
    Title:     spirv_headers is unmaintained, use spirv instead
    Date:      2021-08-16
    ID:        RUSTSEC-2021-0096
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0096
    Dependency tree:
    spirv_headers 1.5.0
    └── naga 0.4.2
        ├── wgpu-core 0.8.1
        │   └── wgpu 0.8.1
        │       ├── egui_wgpu_backend 0.8.0
        │       │   └── client 0.1.0
        │       └── client 0.1.0
        ├── wgpu 0.8.1
        ├── gfx-hal 0.8.0
        │   ├── wgpu-core 0.8.1
        │   ├── gfx-backend-vulkan 0.8.0
        │   │   └── wgpu-core 0.8.1
        │   ├── gfx-backend-metal 0.8.2
        │   │   └── wgpu-core 0.8.1
        │   ├── gfx-backend-gl 0.8.1
        │   │   └── wgpu-core 0.8.1
        │   ├── gfx-backend-empty 0.8.0
        │   │   └── wgpu-core 0.8.1
        │   ├── gfx-backend-dx12 0.8.0
        │   │   └── wgpu-core 0.8.1
        │   ├── gfx-backend-dx11 0.8.0
        │   │   └── wgpu-core 0.8.1
        │   └── gfx-auxil 0.9.0
        │       ├── gfx-backend-dx12 0.8.0
        │       └── gfx-backend-dx11 0.8.0
        ├── gfx-backend-vulkan 0.8.0
        ├── gfx-backend-metal 0.8.2
        └── gfx-backend-gl 0.8.1

    Crate:     stdweb
    Version:   0.4.20
    Warning:   unmaintained
    Title:     stdweb is unmaintained
    Date:      2020-05-04
    ID:        RUSTSEC-2020-0056
    URL:       https://rustsec.org/advisories/RUSTSEC-2020-0056
    Dependency tree:
    stdweb 0.4.20
    └── time 0.2.27
        └── instant 0.1.9
            ├── winit 0.25.0
            │   ├── egui_winit_platform 0.8.0
            │   │   └── client 0.1.0
            │   └── client 0.1.0
            ├── rapier3d 0.8.0
            │   └── common 0.1.0
            │       ├── server 0.1.0
            │       └── client 0.1.0
            ├── parking_lot_core 0.8.3
            │   └── parking_lot 0.11.1
            │       ├── winit 0.25.0
            │       ├── wgpu-core 0.8.1
            │       │   └── wgpu 0.8.1
            │       │       ├── egui_wgpu_backend 0.8.0
            │       │       │   └── client 0.1.0
            │       │       └── client 0.1.0
            │       ├── wgpu 0.8.1
            │       ├── pprof 0.4.3
            │       │   └── common 0.1.0
            │       ├── legion 0.4.0
            │       │   ├── common 0.1.0
            │       │   └── client 0.1.0
            │       ├── gfx-backend-vulkan 0.8.0
            │       │   └── wgpu-core 0.8.1
            │       ├── gfx-backend-metal 0.8.2
            │       │   └── wgpu-core 0.8.1
            │       ├── gfx-backend-gl 0.8.1
            │       │   └── wgpu-core 0.8.1
            │       ├── gfx-backend-dx12 0.8.0
            │       │   └── wgpu-core 0.8.1
            │       └── gfx-backend-dx11 0.8.0
            │           └── wgpu-core 0.8.1
            └── parking_lot 0.11.1

    Crate:     ash
    Version:   0.32.1
    Warning:   unsound
    Title:     Reading on uninitialized memory may cause UB ( `util::read_spv()` )
    Date:      2021-01-07
    ID:        RUSTSEC-2021-0090
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0090
    Dependency tree:
    ash 0.32.1
    └── gfx-backend-vulkan 0.8.0
        └── wgpu-core 0.8.1
            └── wgpu 0.8.1
                ├── egui_wgpu_backend 0.8.0
                │   └── client 0.1.0
                └── client 0.1.0

    Crate:     atty
    Version:   0.2.14
    Warning:   unsound
    Title:     Potential unaligned read
    Date:      2021-07-04
    ID:        RUSTSEC-2021-0145
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0145

    Crate:     bumpalo
    Version:   3.7.0
    Warning:   unsound
    Title:     Use-after-free due to a lifetime error in `Vec::into_iter()`
    Date:      2022-01-14
    ID:        RUSTSEC-2022-0078
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0078
    Dependency tree:
    bumpalo 3.7.0
    └── wasm-bindgen-backend 0.2.74
        └── wasm-bindgen-macro-support 0.2.74
            └── wasm-bindgen-macro 0.2.74
                └── wasm-bindgen 0.2.74
                    ├── wgpu 0.8.1
                    │   ├── egui_wgpu_backend 0.8.0
                    │   │   └── client 0.1.0
                    │   └── client 0.1.0
                    ├── web-sys 0.3.50
                    │   ├── wgpu 0.8.1
                    │   ├── wasm-bindgen-futures 0.4.24
                    │   │   └── wgpu 0.8.1
                    │   ├── plotters 0.3.0
                    │   │   └── criterion 0.3.4
                    │   │       └── common 0.1.0
                    │   │           ├── server 0.1.0
                    │   │           └── client 0.1.0
                    │   ├── glow 0.9.0
                    │   │   └── gfx-backend-gl 0.8.1
                    │   │       └── wgpu-core 0.8.1
                    │   │           └── wgpu 0.8.1
                    │   └── gfx-backend-gl 0.8.1
                    ├── wasm-bindgen-futures 0.4.24
                    ├── stdweb 0.4.20
                    │   └── time 0.2.27
                    │       └── instant 0.1.9
                    │           ├── winit 0.25.0
                    │           │   ├── egui_winit_platform 0.8.0
                    │           │   │   └── client 0.1.0
                    │           │   └── client 0.1.0
                    │           ├── rapier3d 0.8.0
                    │           │   └── common 0.1.0
                    │           ├── parking_lot_core 0.8.3
                    │           │   └── parking_lot 0.11.1
                    │           │       ├── winit 0.25.0
                    │           │       ├── wgpu-core 0.8.1
                    │           │       ├── wgpu 0.8.1
                    │           │       ├── pprof 0.4.3
                    │           │       │   └── common 0.1.0
                    │           │       ├── legion 0.4.0
                    │           │       │   ├── common 0.1.0
                    │           │       │   └── client 0.1.0
                    │           │       ├── gfx-backend-vulkan 0.8.0
                    │           │       │   └── wgpu-core 0.8.1
                    │           │       ├── gfx-backend-metal 0.8.2
                    │           │       │   └── wgpu-core 0.8.1
                    │           │       ├── gfx-backend-gl 0.8.1
                    │           │       ├── gfx-backend-dx12 0.8.0
                    │           │       │   └── wgpu-core 0.8.1
                    │           │       └── gfx-backend-dx11 0.8.0
                    │           │           └── wgpu-core 0.8.1
                    │           └── parking_lot 0.11.1
                    ├── spirv_cross 0.23.1
                    │   ├── gfx-backend-dx12 0.8.0
                    │   ├── gfx-backend-dx11 0.8.0
                    │   └── gfx-auxil 0.9.0
                    │       ├── gfx-backend-dx12 0.8.0
                    │       └── gfx-backend-dx11 0.8.0
                    ├── plotters 0.3.0
                    ├── js-sys 0.3.51
                    │   ├── wgpu 0.8.1
                    │   ├── web-sys 0.3.50
                    │   ├── wasm-bindgen-futures 0.4.24
                    │   ├── spirv_cross 0.23.1
                    │   ├── glow 0.9.0
                    │   └── gfx-backend-gl 0.8.1
                    ├── glow 0.9.0
                    └── gfx-backend-gl 0.8.1

    Crate:     crossbeam-utils
    Version:   0.8.5
    Warning:   unsound
    Title:     Unsoundness of AtomicCell<*64> arithmetics on 32-bit targets that support Atomic*64
    Date:      2022-02-05
    ID:        RUSTSEC-2022-0041
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0041
    Dependency tree:
    crossbeam-utils 0.8.5
    ├── rayon-core 1.9.1
    │   └── rayon 1.5.1
    │       ├── rapier3d 0.8.0
    │       │   └── common 0.1.0
    │       │       ├── server 0.1.0
    │       │       └── client 0.1.0
    │       ├── legion 0.4.0
    │       │   ├── common 0.1.0
    │       │   └── client 0.1.0
    │       ├── criterion 0.3.4
    │       │   └── common 0.1.0
    │       └── common 0.1.0
    ├── crossbeam-queue 0.3.2
    │   ├── mio-misc 1.2.1
    │   │   └── winit 0.25.0
    │   │       ├── egui_winit_platform 0.8.0
    │   │       │   └── client 0.1.0
    │   │       └── client 0.1.0
    │   └── crossbeam 0.8.1
    │       ├── rapier3d 0.8.0
    │       └── mio-misc 1.2.1
    ├── crossbeam-epoch 0.9.5
    │   ├── crossbeam-deque 0.8.0
    │   │   ├── rayon-core 1.9.1
    │   │   ├── rayon 1.5.1
    │   │   └── crossbeam 0.8.1
    │   └── crossbeam 0.8.1
    ├── crossbeam-deque 0.8.0
    ├── crossbeam-channel 0.5.1
    │   ├── rayon-core 1.9.1
    │   ├── legion 0.4.0
    │   └── crossbeam 0.8.1
    └── crossbeam 0.8.1

    Crate:     gfx-auxil
    Version:   0.9.0
    Warning:   unsound
    Title:     Reading on uninitialized buffer may cause UB ( `gfx_auxil::read_spirv()` )
    Date:      2021-01-07
    ID:        RUSTSEC-2021-0091
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0091
    Dependency tree:
    gfx-auxil 0.9.0
    ├── gfx-backend-dx12 0.8.0
    │   └── wgpu-core 0.8.1
    │       └── wgpu 0.8.1
    │           ├── egui_wgpu_backend 0.8.0
    │           │   └── client 0.1.0
    │           └── client 0.1.0
    └── gfx-backend-dx11 0.8.0
        └── wgpu-core 0.8.1

    Crate:     pprof
    Version:   0.4.3
    Warning:   unsound
    Title:     Unsound usages of `std::slice::from_raw_parts`
    Date:      2024-12-04
    ID:        RUSTSEC-2024-0408
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0408
    Dependency tree:
    pprof 0.4.3
    └── common 0.1.0
        ├── server 0.1.0
        └── client 0.1.0

    Crate:     ahash
    Version:   0.4.7
    Warning:   yanked
    Dependency tree:
    ahash 0.4.7
    └── hashbrown 0.9.1
        ├── indexmap 1.6.2
        │   ├── petgraph 0.5.1
        │   │   └── naga 0.4.2
        │   │       ├── wgpu-core 0.8.1
        │   │       │   └── wgpu 0.8.1
        │   │       │       ├── egui_wgpu_backend 0.8.0
        │   │       │       │   └── client 0.1.0
        │   │       │       └── client 0.1.0
        │   │       ├── wgpu 0.8.1
        │   │       ├── gfx-hal 0.8.0
        │   │       │   ├── wgpu-core 0.8.1
        │   │       │   ├── gfx-backend-vulkan 0.8.0
        │   │       │   │   └── wgpu-core 0.8.1
        │   │       │   ├── gfx-backend-metal 0.8.2
        │   │       │   │   └── wgpu-core 0.8.1
        │   │       │   ├── gfx-backend-gl 0.8.1
        │   │       │   │   └── wgpu-core 0.8.1
        │   │       │   ├── gfx-backend-empty 0.8.0
        │   │       │   │   └── wgpu-core 0.8.1
        │   │       │   ├── gfx-backend-dx12 0.8.0
        │   │       │   │   └── wgpu-core 0.8.1
        │   │       │   ├── gfx-backend-dx11 0.8.0
        │   │       │   │   └── wgpu-core 0.8.1
        │   │       │   └── gfx-auxil 0.9.0
        │   │       │       ├── gfx-backend-dx12 0.8.0
        │   │       │       └── gfx-backend-dx11 0.8.0
        │   │       ├── gfx-backend-vulkan 0.8.0
        │   │       ├── gfx-backend-metal 0.8.2
        │   │       └── gfx-backend-gl 0.8.1
        │   └── inferno 0.10.6
        │       └── pprof 0.4.3
        │           └── common 0.1.0
        │               ├── server 0.1.0
        │               └── client 0.1.0
        └── gpu-descriptor 0.1.1
            └── wgpu-core 0.8.1

    Crate:     ahash
    Version:   0.6.3
    Warning:   yanked
    Dependency tree:
    ahash 0.6.3
    └── inferno 0.10.6
        └── pprof 0.4.3
            └── common 0.1.0
                ├── server 0.1.0
                └── client 0.1.0

    Crate:     ahash
    Version:   0.7.4
    Warning:   yanked
    Dependency tree:
    ahash 0.7.4
    └── epaint 0.12.0
        └── egui 0.12.0
            ├── epi 0.12.0
            │   └── egui_wgpu_backend 0.8.0
            │       └── client 0.1.0
            ├── egui_winit_platform 0.8.0
            │   └── client 0.1.0
            └── client 0.1.0

    Crate:     bytemuck
    Version:   1.7.0
    Warning:   yanked
    Dependency tree:
    bytemuck 1.7.0
    ├── wide 0.6.5
    │   └── simba 0.4.0
    │       ├── rapier3d 0.8.0
    │       │   └── common 0.1.0
    │       │       ├── server 0.1.0
    │       │       └── client 0.1.0
    │       ├── parry3d 0.4.2
    │       │   └── rapier3d 0.8.0
    │       └── nalgebra 0.26.2
    │           ├── rapier3d 0.8.0
    │           ├── parry3d 0.4.2
    │           ├── common 0.1.0
    │           └── client 0.1.0
    ├── safe_arch 0.5.2
    │   └── wide 0.6.5
    ├── rgb 0.8.27
    │   └── inferno 0.10.6
    │       └── pprof 0.4.3
    │           └── common 0.1.0
    ├── nalgebra 0.26.2
    ├── egui_wgpu_backend 0.8.0
    │   └── client 0.1.0
    └── client 0.1.0

    Crate:     crossbeam-channel
    Version:   0.5.1
    Warning:   yanked
    Dependency tree:
    crossbeam-channel 0.5.1
    ├── rayon-core 1.9.1
    │   └── rayon 1.5.1
    │       ├── rapier3d 0.8.0
    │       │   └── common 0.1.0
    │       │       ├── server 0.1.0
    │       │       └── client 0.1.0
    │       ├── legion 0.4.0
    │       │   ├── common 0.1.0
    │       │   └── client 0.1.0
    │       ├── criterion 0.3.4
    │       │   └── common 0.1.0
    │       └── common 0.1.0
    ├── legion 0.4.0
    └── crossbeam 0.8.1
        ├── rapier3d 0.8.0
        └── mio-misc 1.2.1
            └── winit 0.25.0
                ├── egui_winit_platform 0.8.0
                │   └── client 0.1.0
                └── client 0.1.0

    Crate:     crossbeam-deque
    Version:   0.8.0
    Warning:   yanked

    Crate:     crossbeam-utils
    Version:   0.8.5
    Warning:   yanked

    Crate:     futures-util
    Version:   0.3.15
    Warning:   yanked
    Dependency tree:
    futures-util 0.3.15
    ├── futures-executor 0.3.15
    │   └── futures 0.3.15
    │       └── client 0.1.0
    └── futures 0.3.15

    Crate:     rgb
    Version:   0.8.27
    Warning:   yanked
    Dependency tree:
    rgb 0.8.27
    └── inferno 0.10.6
        └── pprof 0.4.3
            └── common 0.1.0
                ├── server 0.1.0
                └── client 0.1.0

    Crate:     slotmap
    Version:   0.4.0
    Warning:   yanked
    Dependency tree:
    slotmap 0.4.0
    └── glow 0.9.0
        └── gfx-backend-gl 0.8.1
            └── wgpu-core 0.8.1
                └── wgpu 0.8.1
                    ├── egui_wgpu_backend 0.8.0
                    │   └── client 0.1.0
                    └── client 0.1.0

    Crate:     zeroize_derive
    Version:   1.1.0
    Warning:   yanked

    error: 12 vulnerabilities found!
    warning: 28 allowed warnings found
    ```
* highlight-assertions: OK (although there are some unmaintained crates)
* hmm: OK (although there are some unmaintained crates)

* icebreaker: highest severity is High

    ```
    Vulnerability #1: GO-2026-4337
        Unexpected session resumption in crypto/tls
    More info: https://pkg.go.dev/vuln/GO-2026-4337
    Standard library
        Found in: crypto/tls@go1.25.6
        Fixed in: crypto/tls@go1.25.7
        Example traces found:
        #1: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls tls.Conn.HandshakeContext
        #2: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls tls.Conn.Read
        #3: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls tls.Conn.Write

    Vulnerability #2: GO-2024-2687
        HTTP/2 CONTINUATION flood in net/http
    More info: https://pkg.go.dev/vuln/GO-2024-2687
    Module: golang.org/x/net
        Found in: golang.org/x/net@v0.10.0
        Fixed in: golang.org/x/net@v0.23.0
        Example traces found:
        #1: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.ConnectionError.Error
        #2: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.ErrCode.String
        #3: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.FrameHeader.String
        #4: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.FrameType.String
        #5: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.FrameWriteRequest.String
        #6: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.Server.ServeConn
        #7: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.Setting.String
        #8: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.SettingID.String
        #9: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.StreamError.Error
        #10: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.chunkWriter.Write
        #11: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.connError.Error
        #12: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.duplicatePseudoHeaderError.Error
        #13: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.headerFieldNameError.Error
        #14: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.headerFieldValueError.Error
        #15: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.pseudoHeaderError.Error
        #16: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.requestBody.Close
        #17: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.requestBody.Read
        #18: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.responseWriter.Write
        #19: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.responseWriter.WriteHeader
        #20: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.responseWriter.WriteString
        #21: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.writeData.String

    Vulnerability #3: GO-2023-2102
        HTTP/2 rapid reset can cause excessive work in net/http
    More info: https://pkg.go.dev/vuln/GO-2023-2102
    Module: golang.org/x/net
        Found in: golang.org/x/net@v0.10.0
        Fixed in: golang.org/x/net@v0.17.0
        Example traces found:
        #1: main.go:189:12: icebreaker.main calls gin.Engine.Run, which eventually calls http2.Server.ServeConn

    Your code is affected by 3 vulnerabilities from 1 module and the Go standard library.
    This scan also found 5 vulnerabilities in packages you import and 8
    vulnerabilities in modules you require, but your code doesn't appear to call
    these vulnerabilities.
    Use '-show verbose' for more details.
    ```
* image-roll: highest severity is High

    ```
    Crate:     regex
    Version:   1.5.4
    Title:     Regexes with large repetitions on empty sub-expressions take a very long time to parse
    Date:      2022-03-08
    ID:        RUSTSEC-2022-0013
    URL:       https://rustsec.org/advisories/RUSTSEC-2022-0013
    Severity:  7.5 (high)
    Solution:  Upgrade to >=1.5.5
    Dependency tree:
    regex 1.5.4
    ├── zbus_macros 2.1.1
    │   └── zbus 2.1.1
    │       └── ashpd 0.3.2
    │           └── image-roll 2.1.0
    └── env_logger 0.9.0
        └── image-roll 2.1.0

    Crate:     atty
    Version:   0.2.14
    Warning:   unmaintained
    Title:     `atty` is unmaintained
    Date:      2024-09-25
    ID:        RUSTSEC-2024-0375
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0375
    Dependency tree:
    atty 0.2.14
    └── env_logger 0.9.0
        └── image-roll 2.1.0

    Crate:     derivative
    Version:   2.2.0
    Warning:   unmaintained
    Title:     `derivative` is unmaintained; consider using an alternative
    Date:      2024-06-26
    ID:        RUSTSEC-2024-0388
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0388
    Dependency tree:
    derivative 2.2.0
    └── zbus 2.1.1
        └── ashpd 0.3.2
            └── image-roll 2.1.0

    Crate:     instant
    Version:   0.1.12
    Warning:   unmaintained
    Title:     `instant` is unmaintained
    Date:      2024-09-01
    ID:        RUSTSEC-2024-0384
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0384
    Dependency tree:
    instant 0.1.12
    └── fastrand 1.7.0
        ├── futures-lite 1.12.0
        │   ├── async-io 1.6.0
        │   │   └── zbus 2.1.1
        │   │       └── ashpd 0.3.2
        │   │           └── image-roll 2.1.0
        │   └── async-executor 1.4.1
        │       └── zbus 2.1.1
        └── async-executor 1.4.1

    Crate:     proc-macro-error
    Version:   1.0.4
    Warning:   unmaintained
    Title:     proc-macro-error is unmaintained
    Date:      2024-09-01
    ID:        RUSTSEC-2024-0370
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0370
    Dependency tree:
    proc-macro-error 1.0.4
    ├── gtk4-macros 0.4.8
    │   └── gtk4 0.4.8
    │       └── image-roll 2.1.0
    └── glib-macros 0.15.3
        └── glib 0.15.5
            ├── pango 0.15.2
            │   ├── gtk4 0.4.8
            │   ├── gsk4 0.4.8
            │   │   └── gtk4 0.4.8
            │   └── gdk4 0.4.8
            │       ├── gtk4 0.4.8
            │       └── gsk4 0.4.8
            ├── gtk4 0.4.8
            ├── gsk4 0.4.8
            ├── graphene-rs 0.15.1
            │   ├── gtk4 0.4.8
            │   └── gsk4 0.4.8
            ├── gio 0.15.5
            │   ├── gtk4 0.4.8
            │   ├── gdk4 0.4.8
            │   └── gdk-pixbuf 0.15.4
            │       ├── gtk4 0.4.8
            │       └── gdk4 0.4.8
            ├── gdk4 0.4.8
            ├── gdk-pixbuf 0.15.4
            └── cairo-rs 0.15.1
                ├── gtk4 0.4.8
                ├── gsk4 0.4.8
                └── gdk4 0.4.8

    Crate:     atty
    Version:   0.2.14
    Warning:   unsound
    Title:     Potential unaligned read
    Date:      2021-07-04
    ID:        RUSTSEC-2021-0145
    URL:       https://rustsec.org/advisories/RUSTSEC-2021-0145

    Crate:     enumflags2
    Version:   0.7.3
    Warning:   unsound
    Title:     Adverserial use of `make_bitflags!` macro can cause undefined behavior
    Date:      2023-04-17
    ID:        RUSTSEC-2023-0035
    URL:       https://rustsec.org/advisories/RUSTSEC-2023-0035
    Dependency tree:
    enumflags2 0.7.3
    ├── zvariant 3.1.2
    │   ├── zbus_names 2.1.0
    │   │   └── zbus 2.1.1
    │   │       └── ashpd 0.3.2
    │   │           └── image-roll 2.1.0
    │   └── zbus 2.1.1
    ├── zbus 2.1.1
    └── ashpd 0.3.2

    Crate:     glib
    Version:   0.15.5
    Warning:   unsound
    Title:     Unsoundness in `Iterator` and `DoubleEndedIterator` impls for `glib::VariantStrIter`
    Date:      2024-03-30
    ID:        RUSTSEC-2024-0429
    URL:       https://rustsec.org/advisories/RUSTSEC-2024-0429
    Dependency tree:
    glib 0.15.5
    ├── pango 0.15.2
    │   ├── gtk4 0.4.8
    │   │   └── image-roll 2.1.0
    │   ├── gsk4 0.4.8
    │   │   └── gtk4 0.4.8
    │   └── gdk4 0.4.8
    │       ├── gtk4 0.4.8
    │       └── gsk4 0.4.8
    ├── gtk4 0.4.8
    ├── gsk4 0.4.8
    ├── graphene-rs 0.15.1
    │   ├── gtk4 0.4.8
    │   └── gsk4 0.4.8
    ├── gio 0.15.5
    │   ├── gtk4 0.4.8
    │   ├── gdk4 0.4.8
    │   └── gdk-pixbuf 0.15.4
    │       ├── gtk4 0.4.8
    │       └── gdk4 0.4.8
    ├── gdk4 0.4.8
    ├── gdk-pixbuf 0.15.4
    └── cairo-rs 0.15.1
        ├── gtk4 0.4.8
        ├── gsk4 0.4.8
        └── gdk4 0.4.8

    Crate:     enumflags2
    Version:   0.7.3
    Warning:   yanked

    Crate:     futures-util
    Version:   0.3.16
    Warning:   yanked
    Dependency tree:
    futures-util 0.3.16
    ├── zbus 2.1.1
    │   └── ashpd 0.3.2
    │       └── image-roll 2.1.0
    ├── futures-executor 0.3.16
    │   ├── glib 0.15.5
    │   │   ├── pango 0.15.2
    │   │   │   ├── gtk4 0.4.8
    │   │   │   │   └── image-roll 2.1.0
    │   │   │   ├── gsk4 0.4.8
    │   │   │   │   └── gtk4 0.4.8
    │   │   │   └── gdk4 0.4.8
    │   │   │       ├── gtk4 0.4.8
    │   │   │       └── gsk4 0.4.8
    │   │   ├── gtk4 0.4.8
    │   │   ├── gsk4 0.4.8
    │   │   ├── graphene-rs 0.15.1
    │   │   │   ├── gtk4 0.4.8
    │   │   │   └── gsk4 0.4.8
    │   │   ├── gio 0.15.5
    │   │   │   ├── gtk4 0.4.8
    │   │   │   ├── gdk4 0.4.8
    │   │   │   └── gdk-pixbuf 0.15.4
    │   │   │       ├── gtk4 0.4.8
    │   │   │       └── gdk4 0.4.8
    │   │   ├── gdk4 0.4.8
    │   │   ├── gdk-pixbuf 0.15.4
    │   │   └── cairo-rs 0.15.1
    │   │       ├── gtk4 0.4.8
    │   │       ├── gsk4 0.4.8
    │   │       └── gdk4 0.4.8
    │   └── futures 0.3.16
    │       └── ashpd 0.3.2
    └── futures 0.3.16

    error: 1 vulnerability found!
    warning: 9 allowed warnings found
    ```
