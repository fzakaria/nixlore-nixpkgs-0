From: "jonhoo" <jonhoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prefetch-npm-deps: `fixup_lockfile` panics when `resolved` URLs contain explicit default port
Date: Wed, 04 Mar 2026 20:30:29 +0000
Message-ID: <496687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496687
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)
- Stable (25.11)

### Describe the bug

`prefetch-npm-deps --fixup-lockfile` panics with `dependency should have a hash` when the `package-lock.json` contains `resolved` URLs with an explicit default port (e.g., `https://registry.example.com:443/...`).

The root cause is a URL normalization mismatch between `map_cache` and `fixup_lockfile`:

1. [`map_cache()`](https://github.com/NixOS/nixpkgs/blob/d6626a78fc181e41f0e82b2a9b7487b680b927d2/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L323) returns `HashMap<Url, String>`. The `Url` type [normalizes default ports](https://github.com/servo/rust-url/issues/706), so when serialized to JSON via `serde_json::to_string`, an explicitly-given but default port (`:443` for HTTPS, `:80` for HTTP) is stripped.
2. The serialized map is later deserialized as `HashMap<String, String>` in the [`--fixup-lockfile` path](https://github.com/NixOS/nixpkgs/blob/0af10d91b021634d76e5dce0593725d18f7179c2/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L384), which thus ends up using the *normalized* URL strings as keys.
3. `fixup_lockfile` then [looks up the *raw* `resolved` string from the lockfile in this map](https://github.com/NixOS/nixpkgs/blob/0af10d91b021634d76e5dce0593725d18f7179c2/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L252)). The raw string still has `:443`, the cache key doesn't, so the lookup fails and [`.expect()` panics](https://github.com/NixOS/nixpkgs/blob/0af10d91b021634d76e5dce0593725d18f7179c2/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L253) (currently with an [unhelpful error message](https://github.com/NixOS/nixpkgs/pull/496663)).

This happens in practice when upstream's `package-lock.json` was generated against an npm registry that includes the port in its URLs (e.g., an Artifactory proxy: `https://artifactory.example.com:443/api/npm/npm-all/...`).

### Steps to reproduce

Any `package-lock.json` with `:443` in its resolved URLs will trigger this. Minimal example:
```json
{
  "lockfileVersion": 3,
  "packages": {
    "": {},
    "node_modules/foo": {
      "resolved": "https://registry.npmjs.org:443/foo/-/foo-1.0.0.tgz",
      "integrity": "sha512-abc"
    }
  }
}
```
### Expected behaviour

fixup_lockfile should handle URL-equivalent resolved values (with or without default port) without panicking. Either:

- Use String keys in map_cache instead of Url (avoiding normalization entirely), or
- Parse the resolved string as a Url before the cache lookup in fixup_lockfile (so both sides are normalized)

### Notify maintainers

@winterqt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496687
