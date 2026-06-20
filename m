From: "Celibistrial" <Celibistrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbfc-linux: 0.3.19 -> 0.5.2
Date: Sat, 20 Jun 2026 13:18:13 +0000
Message-ID: <533449.c4758135845@nixpkgs.nixlore.dev>
In-Reply-To: <533449@nixpkgs.nixlore.dev>
References: <533449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533449#issuecomment-4758135845
X-GitHub-Login: Celibistrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bump! A few things before merge:

**1. `buildInputs` vs `nativeBuildInputs` (blocking)**

`lua5_4`, `curl`, `libxml2`, and `openssl` are linked into the binaries (`-lcurl -lcrypto -llua -lxml2` in the Makefile / `configure.ac`), so they're runtime/link-time deps and belong in `buildInputs`. Only the build tools stay in `nativeBuildInputs`. The current split builds fine natively (both lists resolve to the same packages) but breaks cross-compilation.

**2. `autoreconfHook`?**

Any reason for switching off `autoreconfHook` to manual `autoconf`/`automake` + `preConfigure = "./autogen.sh"`? `autogen.sh` looks like it's just `autoreconf --force --install`, which the hook already handles — so I'd expect this to work:

```nix
  nativeBuildInputs = [
    autoreconfHook
    pkg-config
  ];

  buildInputs = [
    lua5_4
    curl
    libxml2
    openssl
  ];

  # drop preConfigure / autogen.sh
```

(keeping `pkg-config` since the Makefile probes `lua5.4` / `libxml-2.0`). Did you hit something that needed the manual path?

**3. License (blocking)**

`lib.licenses.gpl3` is a deprecated alias. Upstream ships bare GPLv3 with no "or later" grant, so this should be `gpl3Only`.

**4. Nice-to-have**

Given the ~1-year gap, consider `passthru.updateScript = nix-update-script { };` and a `versionCheckHook` to assert `nbfc --version`. Not blocking.

Dropping `--prefix`/`--sysconfdir` is fine — both matched the autoconf defaults (`$out` / `$out/etc`), and the install + compiled-in lookup paths derive from the same vars, so config discovery is unaffected.
