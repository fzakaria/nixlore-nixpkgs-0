From: "Colecf" <Colecf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eigenwallet: Does not start
Date: Sun, 27 Jul 2025 18:26:04 +0000
Message-ID: <428903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428903
X-GitHub-Login: Colecf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The eigenwallet package does not start properly on NixOS. A window opens, but displays a blank screen. It appears it attempts to download a precompiled binary at runtime and run it, which doesn't work on nixos.

Technically I'm on NixOS 25.05 but am using the eigenwallet package from unstable.



### Steps to reproduce

Just install the eigenwallet package and run `unstoppableswap-gui-rs`.


### Expected behaviour

The app should work

### Screenshots

_No response_

### Relevant log output

```console
$ unstoppableswap-gui-rs 
Failed to create GBM buffer of size 800x700: Invalid argument
2025-07-27T02:37:02.593127281Z  INFO Initialized tracing. General logs will be written to swap-all.log, and verbose logs to tracing*.log level_filter=debug logs_dir=/home/cole/.local/share/xmr-btc-swap/cli/mainnet/logs
2025-07-27T02:37:02.593184165Z  INFO Setting up context binary="cli" version="2.0.3-dirty" os="linux" arch="x86_64"
2025-07-27T02:37:02.593208886Z DEBUG Creating and using new sqlite database.
2025-07-27T02:37:02.7651606Z DEBUG Initializing Electrum load balancer servers=["ssl://electrum.blockstream.info:50002", "tcp://electrum.blockstream.info:50001", "ssl://bitcoin.stackwallet.com:50002", "ssl://b.1209k.com:50002", "tcp://electrum.coinucopia.io:50001"] server_count=5 timeout_seconds=7 min_retries=10
2025-07-27T02:37:02.76649609Z DEBUG Bootstrapping Tor client
2025-07-27T02:37:02.792547365Z DEBUG RPC exec path: /home/cole/.local/share/xmr-btc-swap/cli/mainnet/monero/monero-wallet-rpc
2025-07-27T02:37:02.798028536Z  INFO Starting initial Bitcoin wallet scan. This might take a while...
2025-07-27T02:37:03.713972155Z DEBUG Full scanning Bitcoin wallet, currently at index 0. We will scan around 500 in total.
2025-07-27T02:37:03.714219729Z DEBUG Full scanning Bitcoin wallet, currently at index 1. We will scan around 500 in total.
2025-07-27T02:37:03.865386426Z DEBUG Full scanning Bitcoin wallet, currently at index 52. We will scan around 500 in total.
2025-07-27T02:37:04.256993902Z DEBUG Full scanning Bitcoin wallet, currently at index 103. We will scan around 500 in total.
2025-07-27T02:37:04.427038295Z DEBUG Full scanning Bitcoin wallet, currently at index 153. We will scan around 500 in total.
2025-07-27T02:37:04.725264725Z DEBUG Full scanning Bitcoin wallet, currently at index 203. We will scan around 500 in total.
2025-07-27T02:37:04.875114622Z DEBUG Full scanning Bitcoin wallet, currently at index 254. We will scan around 500 in total.
2025-07-27T02:37:05.544768404Z DEBUG Full scanning Bitcoin wallet, currently at index 305. We will scan around 500 in total.
2025-07-27T02:37:05.843363757Z DEBUG Full scanning Bitcoin wallet, currently at index 356. We will scan around 500 in total.
2025-07-27T02:37:06.125571559Z DEBUG Full scanning Bitcoin wallet, currently at index 432. We will scan around 532 in total.
2025-07-27T02:37:09.489428643Z  INFO Downloading monero-wallet-rpc progress="0%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:11.972024236Z  INFO Downloading monero-wallet-rpc progress="10%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:14.677032635Z  INFO Downloading monero-wallet-rpc progress="20%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:17.306145558Z  INFO Downloading monero-wallet-rpc progress="30%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:20.041297651Z  INFO Downloading monero-wallet-rpc progress="40%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:22.736918624Z  INFO Downloading monero-wallet-rpc progress="50%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:25.054666625Z  INFO Downloading monero-wallet-rpc progress="60%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:27.640414093Z  INFO Downloading monero-wallet-rpc progress="70%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:29.550062228Z  INFO Downloading monero-wallet-rpc progress="80%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:31.368371212Z  INFO Downloading monero-wallet-rpc progress="90%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:34.302025873Z  INFO Downloading monero-wallet-rpc progress="100%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:34.302057476Z DEBUG Hashes match
2025-07-27T02:37:34.302071222Z DEBUG Extracting archive
2025-07-27T02:37:34.472053919Z DEBUG Attempting to start monero-wallet-rpc process
2025-07-27T02:37:35.620162924Z DEBUG Found available Monero daemon daemon=xmr-node.cakewallet.com:18081
2025-07-27T02:37:35.620209357Z DEBUG Starting monero-wallet-rpc daemon_address=xmr-node.cakewallet.com:18081 port=37793
Could not start dynamically linked executable: /home/cole/.local/share/xmr-btc-swap/cli/mainnet/monero/monero-wallet-rpc
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
2025-07-27T02:37:35.63119417Z ERROR Failed to initialize context error=Failed to start monero-wallet-rpc process

Caused by:
    0: error sending request for url (http://127.0.0.1:37793/json_rpc)
    1: error sending request for url (http://127.0.0.1:37793/json_rpc)
    2: client error (Connect)
    3: tcp connect error: Connection refused (os error 111)
    4: Connection refused (os error 111)
2025-07-27T02:37:37.656484572Z DEBUG Reading in seed from /home/cole/.local/share/xmr-btc-swap/cli/mainnet/seed.pem
2025-07-27T02:37:37.656511767Z DEBUG Using existing sqlite database.
2025-07-27T02:37:37.657400686Z DEBUG Initializing Electrum load balancer servers=["ssl://electrum.blockstream.info:50002", "tcp://electrum.blockstream.info:50001", "ssl://bitcoin.stackwallet.com:50002", "ssl://b.1209k.com:50002", "tcp://electrum.coinucopia.io:50001"] server_count=5 timeout_seconds=7 min_retries=10
2025-07-27T02:37:37.657576783Z DEBUG RPC exec path: /home/cole/.local/share/xmr-btc-swap/cli/mainnet/monero/monero-wallet-rpc
2025-07-27T02:37:37.658557079Z DEBUG Bootstrapping Tor client
2025-07-27T02:37:37.660791273Z DEBUG RPC version output: 
2025-07-27T02:37:37.660843906Z  INFO Removing old version of monero-wallet-rpc
2025-07-27T02:37:37.661616971Z DEBUG Loading existing Bitcoin wallet from database
2025-07-27T02:37:37.743990356Z  INFO Downloading monero-wallet-rpc progress="0%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:40.093443222Z  INFO Downloading monero-wallet-rpc progress="10%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:41.979204085Z  INFO Downloading monero-wallet-rpc progress="20%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:43.975229589Z  INFO Downloading monero-wallet-rpc progress="30%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:45.981529557Z  INFO Downloading monero-wallet-rpc progress="40%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:47.914541649Z  INFO Downloading monero-wallet-rpc progress="50%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:49.837570181Z  INFO Downloading monero-wallet-rpc progress="60%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:51.979859153Z  INFO Downloading monero-wallet-rpc progress="70%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:53.851498612Z  INFO Downloading monero-wallet-rpc progress="80%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:55.683291063Z  INFO Downloading monero-wallet-rpc progress="90%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:57.167639197Z  INFO Downloading monero-wallet-rpc progress="100%" size=78.63 MiB download_url="https://downloads.getmonero.org/cli/monero-linux-x64-v0.18.4.0.tar.bz2"
2025-07-27T02:37:57.167667561Z DEBUG Hashes match
2025-07-27T02:37:57.167681058Z DEBUG Extracting archive
2025-07-27T02:37:57.285344073Z DEBUG Attempting to start monero-wallet-rpc process
2025-07-27T02:37:57.430338374Z DEBUG Found available Monero daemon daemon=xmr-node.cakewallet.com:18081
2025-07-27T02:37:57.430414853Z DEBUG Starting monero-wallet-rpc daemon_address=xmr-node.cakewallet.com:18081 port=37715
Could not start dynamically linked executable: /home/cole/.local/share/xmr-btc-swap/cli/mainnet/monero/monero-wallet-rpc
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
2025-07-27T02:37:57.433057894Z ERROR Failed to initialize context error=Failed to start monero-wallet-rpc process

Caused by:
    0: error sending request for url (http://127.0.0.1:37715/json_rpc)
    1: error sending request for url (http://127.0.0.1:37715/json_rpc)
    2: client error (Connect)
    3: tcp connect error: Connection refused (os error 111)
    4: Connection refused (os error 111)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`


### Notify maintainers

@JacoMalan1 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428903
