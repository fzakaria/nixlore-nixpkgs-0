From: "hamidr" <hamidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Thu, 12 Feb 2026 13:12:39 +0000
Message-ID: <484447.c3890884456@nixpkgs.nixlore.dev>
In-Reply-To: <484447@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#issuecomment-3890884456
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mana-byte Addressed the review comments:

- Switched `real-ladybug` from `fetchPypi` to `fetchFromGitHub` with `tag = "v${finalAttrs.version}"`
- Added `changelog` to meta using `${finalAttrs.src.tag}`

Regarding tests: I attempted to enable `pytestCheckHook` with the upstream test suite at `tools/python_api/test`. Out of 96 tests, 51 passed but 45 failed. The failures are in tests that use the `conn_db_readonly`/`conn_db_readwrite` fixtures from `conftest.py`, which call `init_db()` → `init_demo()`. The `init_demo` function reads `copy.cypher` and tries to substitute dataset file paths using a regex, but the path resolution doesn't work correctly inside the nix build sandbox. The `LBUG_ROOT` (computed as `Path(__file__).parent.parent.parent.parent`) resolves correctly, but the `data_file_regex.sub()` call in `init_demo` fails to rewrite the bare filenames (e.g. `"user.csv"`) in the demo-db `copy.cypher` to absolute paths.

Tests are disabled with `doCheck = false` for now. `pythonImportsCheck` still verifies the module loads correctly.
