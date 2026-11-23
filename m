From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] or-tools, openroad: fix build with swig 4.5
Date: Mon, 23 Nov 2026 16:45:53 +0000
Message-ID: <592185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592185
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swig 4.5.1 (from the staging-next merge #588926) dropped the Python 2 compatibility aliases (`PyInt_Check`, `PyInt_AsLong`, `PyInt_FromLong`, `PyString_AsString`, `PyString_FromString`, ...). `or-tools` and `openroad` still use them in their SWIG interface files, so both fail to build on master, and with them `librelane`.

- `or-tools: fix build with swig 4.5`: replaces the `PyInt_*` aliases with `PyLong_*`. Upstream fixed this after 9.15 (google/or-tools@2f1cad6ba4), but on a reorganized tree that doesn't apply to 9.15.
- `openroad: fix build with swig 4.5`: maps the aliases used by the odb Python bindings exactly as swig 4.4's `pyhead.swg` defined them (`PyString_AsString` -> `PyBytes_AsString`, `PyString_FromString` -> `PyUnicode_FromString`, `PyInt_*` -> `PyLong_*`). Upstream OpenROAD still uses the old names.

Tested on x86_64-linux:
- `or-tools`: builds, 611/611 tests pass; the Python routing and linear solver wrappers solve small problems correctly.
- `openroad`: builds, 8101/8101 tests pass; the odb Python API with enum typemaps (`setOrient("MX")`, `getType()`, `getSigType()`) works.

`librelane` additionally needs #592082 (`pdk-ciel` vs. click 8.5).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592185
base-commit: cbdd05d178352f9e2635a49595b39bd5f2539a36
