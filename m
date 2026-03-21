From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradle.fetchDeps: add overrideDeps parameter
Date: Sat, 21 Mar 2026 13:40:52 +0000
Message-ID: <501947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501947
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add an `overrideDeps` parameter to `gradle.fetchDeps` that lets users transform the decompressed dependency map before fetching
- Useful for packages with snapshot URLs whose content changes frequently, causing stale hashes in `deps.json`

## Usage

```nix
mitmCache = gradle.fetchDeps {
  inherit (finalAttrs) pname;
  data = ./deps.json;
  overrideDeps = deps: removeAttrs deps [
    "https://repo.example.com/snapshots/com/example/play-sdk/index/snapshot.gz"
  ];
};
```

## Changes
- `fetch-deps.nix`: added `overrideDeps ? lib.id` parameter, applied to `finalData` before passing to `mitm-cache.fetch`
- `gradle.section.md`: documented the new parameter with examples

Fixes #501643

cc @chayleaf @mrcjkb @FliegendeWurst

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501947
base-commit: 21c7f0e6b0fe7fe7ca0872f2da461d4c07b8fe7d
