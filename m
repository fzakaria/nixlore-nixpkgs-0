From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextflow: makeWrapper --set NXF_OPTS prevents $USER expansion at runtime
Date: Thu, 19 Feb 2026 03:46:11 +0000
Message-ID: <491970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491970
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `nextflow` package wrapper uses `makeWrapper --set NXF_OPTS "-Duser.name=..."` to pass the current username to the JVM. However, `makeWrapper`'s `--set` flag uses Bash `${value@Q}` quoting internally, which single-quotes the value. This prevents `$USER` from being expanded at runtime.

### Actual wrapper output

```bash
export NXF_OPTS='-Duser.name=${USER}'
```

`${USER}` is a literal string, not expanded.

### Expected wrapper output

```bash
export NXF_OPTS="-Duser.name=$USER"
```

`$USER` should expand to the actual username at runtime.

## Impact

Nextflow passes `-Duser.name=${USER}` (literally) to the JVM, meaning `user.name` is set to the string `${USER}` instead of the actual username. This affects any Nextflow functionality that relies on `System.getProperty("user.name")`.

Related to: https://github.com/NixOS/nixpkgs/issues/192396

## Fix

Replace `--set NXF_OPTS` with `--run 'export NXF_OPTS=...'` to allow shell expansion at runtime. This also preserves any existing `NXF_OPTS` the user may have set.

## Metadata

- Maintainer: @Etjean @mulatta

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491970
