From: "jerome-benoit" <jerome-benoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxPlugins.sensible: /usr/bin/env shebang fails in Nix build sandboxes
Date: Sat, 05 Dec 2026 17:53:10 +0000
Message-ID: <598046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598046
X-GitHub-Login: jerome-benoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05), `0239e8531fa85b5e6c75eb4bac462c20a9aae230`

### Describe the bug

The packaged `sensible.tmux` keeps `#!/usr/bin/env bash`. Executing it in a Nix build sandbox fails before the script starts.

### Steps to reproduce

```sh
nix build --offline --no-link -L --expr 'let p = (builtins.getFlake "github:NixOS/nixpkgs/0239e8531fa85b5e6c75eb4bac462c20a9aae230").legacyPackages.x86_64-linux; in p.runCommand "tmux-sensible-repro" {} ("test ! -e /usr/bin/env\n${p.tmuxPlugins.sensible}/share/tmux-plugins/sensible/sensible.tmux\ntouch $out\n")'
```

### Expected behaviour

The entry point uses a declared store interpreter and can start even when `/usr/bin/env` is absent.

### Relevant log output

```text
sensible.tmux: /usr/bin/env: bad interpreter: No such file or directory (exit 126).
```

### System metadata

x86_64-linux, Nix 2.35.6, sandbox enabled. The tmux plugin recipe is unchanged at master `760df528`; only the pinned revision was executed.

### Additional context

Disclosure: An AI assistant helped investigate, run the reproducer, and draft this report. Reviewed by the submitting account holder before publication.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598046
