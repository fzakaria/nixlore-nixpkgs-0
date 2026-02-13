From: "hamidr" <hamidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Fri, 13 Feb 2026 15:40:23 +0000
Message-ID: <484447.c3897881772@nixpkgs.nixlore.dev>
In-Reply-To: <484447@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#issuecomment-3897881772
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mana-byte Addressed both review items:

**Tests enabled** — Replaced `doCheck = false` with `pytestCheckHook`. 36 tests pass across 6 test files (`test_blob_parameter`, `test_database`, `test_dict`, `test_fsm`, `test_iteration`, `test_version`). Disabled test paths that require:
- Dataset fixtures (`conn_db_readonly`/`conn_db_readwrite`) — `init_demo` path resolution fails in the sandbox
- Optional dependencies (pandas, polars, pyarrow, torch_geometric)
- Subprocess spawning with `build_dir`

Also added `writableTmpDirAsHomeHook` per your suggestion.

**Commits squashed** into the 3 requested commits.
