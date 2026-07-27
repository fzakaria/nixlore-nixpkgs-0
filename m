From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] nodejs: fix cross-compilation
Date: Mon, 27 Jul 2026 09:17:23 +0000
Message-ID: <546221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546221
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #546154 to 26.05.

The regression came from #536002, which was backported to `staging-26.05` in
#536227, so `release-26.05` is affected as well. `configureScript` currently uses
`python.interpreter`, the hostPlatform interpreter, which cannot be executed on
the build platform when cross-compiling:

```
/nix/store/...-stdenv-linux/setup: line 1503:
  /nix/store/...-python3-aarch64-unknown-linux-musl-3.13.14/bin/python3.13:
  cannot execute binary file: Exec format error
```

See #543641 for the report and #546154 for the full analysis.

Targeting `release-26.05` rather than `staging-26.05` because this causes no
rebuilds: `pythonOnBuildForHost` is `python` itself when buildPlatform equals
hostPlatform, so `configureScript` is unchanged for native builds. The eval on
#546154 reported `Rebuild: linux 0, darwin 0`.

## Testing

On #546154, ofborg built both `nodejs-slim` and
`pkgsCross.aarch64-multiplatform-musl.nodejs-slim` successfully on x86_64-linux,
which is the same build platform as in the report.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546221
base-commit: 31f902a8b025670ecae5c90fa81a03da31b8022c
