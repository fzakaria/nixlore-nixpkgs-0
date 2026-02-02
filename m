From: "hukaidong" <hukaidong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: confusing behavior `docSupport = true` builds docs but strips them from being usable
Date: Mon, 02 Feb 2026 01:39:55 +0000
Message-ID: <486122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486122
X-GitHub-Login: hukaidong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #154283

Ruby has `docSupport = true` by default. This builds ri documentation into the `devdoc` output. However, `ridir` is then stripped from `rbconfig.rb`:

```bash
# pkgs/development/interpreters/ruby/default.nix, postInstall
sed -i "s|\$(DESTDIR)$devdoc|\$(datarootdir)/\$(RI_BASE_NAME)|" $rbConfig
sed -i "s|'--with-ridir=$devdoc/share/ri'||" $rbConfig
```

So `ri` cannot find the docs:

```
$ ri Hash
Nothing known about Hash
```

The docs exist in the store — they’re just unreachable without manually setting `RUBYLIB`. This only works in `nix-shell` where the setup hook runs.

## Expected Behavior

If `docSupport = true`, documentation should work. If documentation is intentionally stripped for packages that depend on ruby, then `docSupport` should default to `false` — so users who explicitly enable it get working docs.

Currently we build and store the docs but break their discoverability. What was the intended design here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486122
