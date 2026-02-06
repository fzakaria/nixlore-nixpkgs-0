From: "jordangarrison" <jordangarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: session-desktop: crashes on startup with glibc 2.41+ (executable stack rejection)
Date: Fri, 06 Feb 2026 04:54:03 +0000
Message-ID: <487524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487524
X-GitHub-Login: jordangarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`session-desktop` 1.17.5 fails to launch on systems with glibc 2.41+. The bundled `@signalapp/better-sqlite3` native module (`better_sqlite3.node`) is compiled with an executable stack (`GNU_STACK RWE`), which glibc 2.41+ rejects during `dlopen`. This causes the database to never initialize, making the app completely unusable.

The `better_sqlite3.node` shared library has `GNU_STACK RWE`:
```
$ readelf -l .../better_sqlite3.node | grep -A1 GNU_STACK
  GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RWE    0x10
```
### Steps to reproduce

1. Install `session-desktop` from nixpkgs-unstable (version 1.17.5)
2. Ensure system is running glibc >= 2.41 (nixpkgs-unstable currently ships 2.42)
3. Launch `session-desktop`
4. Observe "Database Error" dialog: `Error: db is not set`

### Expected behaviour

Session Desktop should launch normally and initialize its database.

### Relevant log output
```console
migrateDatabase: Migration without cipher change failed
  .../node_modules/@signalapp/better-sqlite3/build/Release/better_sqlite3.node:
  cannot enable executable stack as shared object requires: Invalid argument
migrateDatabase: migrateSchemaVersion failed {"code":"ERR_DLOPEN_FAILED"}
Database startup error: Error: db is not set
    at Object.initializeSql (.../ts/node/sql.js:89:19)
    at showMainWindow (.../ts/mains/main_node.js:628:25)
    at App.<anonymous> (.../ts/mains/main_node.js:588:15)
```
### Additional context

**Workaround:** Override `session-desktop` to clear the executable stack flag using `execstack -c` from `prelink`:
```nix
(session-desktop.overrideAttrs (old: {
  postFixup = (old.postFixup or "") + ''
    for f in $(find $out -name "*.node" -type f); do
      if ${prelink}/bin/execstack -q "$f" 2>/dev/null | grep -q '^X'; then
        ${prelink}/bin/execstack -c "$f"
      fi
    done
  '';
}))
```
**Suggested fix:** Add the `execstack -c` step to the `session-desktop` package derivation in nixpkgs.

**Notes:**
- `patchelf` does not support clearing executable stack flags
- `objcopy --remove-section .note.GNU-stack` does not work (the flag is in the ELF program header, not a section)
- This may also affect other Electron apps bundling pre-built native `.node` modules with executable stack

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@Alexnortung @UlyssesZh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487524
