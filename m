From: "geoffdavis" <geoffdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?cliamp:_build_fails_on_darwin_=E2=80=94_unix_socket_path_exceed?= =?utf-8?q?s_sun=5Fpath_limit_in_test?=
Date: Fri, 26 Jun 2026 05:57:05 +0000
Message-ID: <535493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535493
X-GitHub-Login: geoffdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`cliamp` fails to build on Darwin (reproduced on aarch64-darwin) because a
test in its check phase cannot bind a unix-domain socket. The socket path,
rooted in the sandbox build directory via `t.TempDir()`, is **107 bytes** —
longer than macOS's **104-byte** `sun_path` limit — so `bind()` returns
`EINVAL`.

```
--- FAIL: TestServerMultipleRequestsSameConnection (0.00s)
    client_test.go:189: NewServer: ipc: listen: listen unix /nix/var/nix/builds/nix-44617-2709901054/TestServerMultipleRequestsSameConnection3822053512/001/cliamp.sock: bind: invalid argument
FAIL    cliamp/ipc      0.325s
FAIL
```

On Linux the limit is 108 bytes, so the same path stays just under it — which
is why Hydra (Linux) builds pass and this only manifests on Darwin. The
existing `__darwinAllowLocalNetworking = true` does not help, since it only
affects TCP / `net/http/httptest`, not unix sockets.

### Steps To Reproduce

On a Darwin machine:

```sh
nix build --impure --expr \
  'with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz") {}; cliamp'
```

### Expected behavior

`cliamp` builds on Darwin.

### Additional context

Affects current `cliamp` (1.57.1) and earlier (also reproduced on 1.50.0).

Fix proposed in #535492: skip `TestServerMultipleRequestsSameConnection` on
Darwin via `checkFlags`. Verified building 1.57.1 on aarch64-darwin with that
change; the rest of the test suite still runs and passes.

### Notify maintainers

@supermarin

### Metadata

- `nix run nixpkgs#cliamp` on aarch64-darwin (nix-darwin), sandboxed build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535493
