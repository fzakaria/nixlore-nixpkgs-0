From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: Remove libsodium and libz transistive dependencies from bitcoin
Date: Mon, 29 Dec 2025 21:00:31 +0000
Message-ID: <474827.c3697534582@nixpkgs.nixlore.dev>
In-Reply-To: <474827@nixpkgs.nixlore.dev>
References: <474827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474827#issuecomment-3697534582
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have drawn more attention to the following:  I see two choices for how to amend the `all-packages.nix` file.  This PR uses

```
  bitcoin = qt6Packages.callPackage ../applications/blockchains/bitcoin {
    withGui = true;
    sqlite = sqlite.override {
      zlib = null;
    };
    zeromq = zeromq.override {
      enableCurve = false;
      enableDrafts = false;
      libsodium = null;
    };
    inherit (darwin) autoSignDarwinBinariesHook;
  };

  bitcoind = bitcoin.override {
    withGui = false;
  };
```
which overrides the `bitcoin` derivation to produce the `bitcoind` derivation.

An alternative is to write
```
  bitcoin = qt6Packages.callPackage ../applications/blockchains/bitcoin {
    withGui = true;
    sqlite = sqlite.override {
      zlib = null;
    };
    zeromq = zeromq.override {
      enableCurve = false;
      enableDrafts = false;
      libsodium = null;
    };
    inherit (darwin) autoSignDarwinBinariesHook;
  };

  bitcoind = callPackage  ../applications/blockchains/bitcoin {
    withGui = false;
    sqlite = sqlite.override {
      zlib = null;
    };
    zeromq = zeromq.override {
      enableCurve = false;
      enableDrafts = false;
      libsodium = null;
    };
    inherit (darwin) autoSignDarwinBinariesHook;
  };
```
Which uses the non-qt based `callPackage`, but ends up duplicating the entire configuration.

However, the two choices lead to an identical package: `/nix/store/h446nxq6zrsdxahxq691d4qrim8dqbx7-bitcoind-30.0`.  I figured sharing the configuration is preferable.  Either way, both inherit the `autoSignDarwinBinariesHook`.
