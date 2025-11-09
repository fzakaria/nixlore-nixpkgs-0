From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add better `lib.dirOf`
Date: Sun, 09 Nov 2025 15:40:48 +0000
Message-ID: <460086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460086
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The built-in `dirOf` _on strings_ does not normalize, and we can't change builtins.
We *can* improve things in `lib`; add a better implementation in `lib`.

Built-in:
```
nix-repl> dirOf "foo//bar/baz/"     
"foo//bar/baz"
```

Proposed:
```
nix-repl> dirOf "foo//bar//baz/"     
"foo/bar"
```

i.e. perform some limited normalization, leaving `..` as is, and performing no symlink resolution (which is too often ambiguous)

Unfortunately, the ideal kind of normalization isn't specified anywhere, but it is sufficiently constrained by our requirements
- Preserve `.`? No, because `.` does not add anything semantically, so removing it from the end does not produce the parent directory.
- Preserve `..`? Yes, because the meaning of `..` depends on the presence of certain symlinks. String-typed paths are not tied to any specific file system and may well refer to a remote NixOS host, for instance. So we can't do any I/O.
- Preserve `//`? No. Completely redundant, except in other path-like DSLs like URIs or tooling specific location strings which we can't reasonably support.
- Preserve trailing slashes? No, because Nix generally doesn't do that, and `dirOf "a/" == "a"` would be unexpected. This makes direct calls to `dirOf` unsuitable for base directory resolution, but that was already the case.


Related
- https://github.com/NixOS/nix/issues/14513

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460086
