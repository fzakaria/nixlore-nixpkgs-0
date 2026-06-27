From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: call configure.py directly
Date: Sat, 27 Jun 2026 11:21:53 +0000
Message-ID: <536002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536002
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`nodejs.nix` currently creates `configureScript` with `writeScript`:

```nix
configureScript = writeScript "nodejs-configure" ''
  exec ${python.executable} configure.py "$@"
'';
```

This produces an executable text file without a shebang. configurePhase then
runs that file as `$configureScript`.

While debugging an aarch64-darwin configurePhase failure in nodejs-slim_26, I
found that this path can enter the shell ENOEXEC fallback before configure.py
starts. In my failing build, the crashed process was bash, not Python or Node.

The wrapper does not add any logic beyond invoking Python, so call configure.py
through the Python interpreter directly instead:

```nix
configureScript = "${python.interpreter} configure.py";
```

This also stops relying on python.executable being resolved through PATH.

## Testing

Evaluated `nodejs-slim_26.configureScript` locally on aarch64-darwin and verified
that it resolves to an absolute Python interpreter invocation.

With this change applied locally, nodejs-slim_26 passed configurePhase and
continued into the normal C++ build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536002
base-commit: 2ff3dd5224af83dc570bfe5394924f4ae8aa6894
