From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 2)
Date: Mon, 02 Mar 2026 00:21:33 +0000
Message-ID: <494400.c3981390126@nixpkgs.nixlore.dev>
In-Reply-To: <494400@nixpkgs.nixlore.dev>
References: <494400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494400#issuecomment-3981390126
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

froide builds fine locally
```nix
❯ nom-build -A froide -A froide-govplan
Finished at 02:32:04 after 10s
/nix/store/qcc6bdlwqqgvs2kvgmfdhllq8hnlqakb-froide-0-unstable-2025-09-10
/nix/store/ksvwayqiznww5yzjifhkh960bspxhf64-froide-govplan-0-unstable-2025-07-14
```
modrinth error unrelated
```nix
       > error[E0308]: mismatched types
       >   --> crates/turborepo-lib/src/commands/daemon.rs:70:30
       >    |
       > 70 |                 let client = connector.clone().connect().await?;
       >    |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `Result<_, DaemonError>`, found `Result<_, DaemonConnectorError>`
       >    |
       >    = note: expected enum `std::result::Result<_, DaemonError>`
       >               found enum `std::result::Result<_, DaemonConnectorError>`
       > help: use the `?` operator to extract the `std::result::Result<_, DaemonConnectorError>` value, propagating a `Result::Err` value to the caller
       >    |
       > 70 |                 let client = connector.clone().connect().await??;
       >    |                                                                +
       >
       > For more information about this error, try `rustc --explain E0308`.
       > error: could not compile `turborepo-lib` (lib) due to 1 previous error
```
