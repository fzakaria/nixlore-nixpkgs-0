From: "nuclearcanopy" <nuclearcanopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] semgrep: set meta.mainProgram
Date: Sat, 24 Oct 2026 22:31:58 +0000
Message-ID: <578547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578547
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getExe semgrep warns because meta.mainProgram isn't set.

cli/pyproject.toml:
```
[project.scripts]
semgrep = "semgrep.console_scripts.entrypoint:main"
pysemgrep = "semgrep.console_scripts.pysemgrep:main"
```

semgrep is the one matching the package name.

Resolves #576780

Checked: `nix-instantiate --eval -A semgrep.meta.mainProgram` -> "semgrep"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578547
base-commit: 77d3a67095252d246038444e5376afb2fc3afad3
