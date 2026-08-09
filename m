From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spec-kit: 0.0.90 -> 0.16.1
Date: Sun, 09 Aug 2026 14:37:30 +0000
Message-ID: <550706.c5232063662@nixpkgs.nixlore.dev>
In-Reply-To: <550706@nixpkgs.nixlore.dev>
References: <550706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550706#issuecomment-5232063662
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version bump itself is fine—build passes and `specify` runs. But the dependency list has an issue:

`gitpython`, `httpx`, `jinja2`, and `truststore` are not declared in upstream v0.16.1's `pyproject.toml`, nor imported anywhere in the source. `httpx` and `truststore` are leftovers from the old version (v0.0.x used httpx + truststore to call the GitHub API; v0.16.1 switched to stdlib `urllib`), while `gitpython` and `jinja2` were never declared upstream.

I rebuilt locally after dropping those 4 and confirmed `specify --version` / `init` still work. Closure goes from 101 → 43 store paths—httpcore, h11, sniffio, certifi, anyio, markupsafe, etc. are all unnecessary transitive deps.

Suggested fix to match upstream:

```diff
   dependencies =
     with python3Packages;
     [
-      gitpython
-      httpx
-      jinja2
       json5
       packaging
       pathspec
       platformdirs
       pyyaml
       readchar
       rich
-      truststore
       typer
-    ]
-    ++ httpx.optional-dependencies.socks;
+    ];
```

Also: upstream `pyproject.toml` lists `click>=8.2.1` explicitly, but it comes in transitively via typer so it's fine either way.
