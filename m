From: "andreaserradev-gbj" <andreaserradev-gbj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] python3Packages.fastmcp: apply upstream teardown fix for anyio >= 4.14
Date: Thu, 29 Oct 2026 17:24:28 +0000
Message-ID: <580411.c6503650235@nixpkgs.nixlore.dev>
In-Reply-To: <580411@nixpkgs.nixlore.dev>
References: <580411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580411#issuecomment-6503650235
X-GitHub-Login: andreaserradev-gbj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter — done, this PR now carries the fetchpatch instead of the `disabledTests` delta (rewritten as a single amended commit; the PR stays the same).

Two things the upstream commit needs to land on 3.2.3, both now in the change:

1. **Path**: #4363 edits `fastmcp_slim/fastmcp/server/providers/proxy.py`, the layout after the `src/` → `fastmcp_slim/` restructure in 3.3.0. 3.2.3 is still `src/fastmcp/server/providers/proxy.py`, so plain `fetchpatch` fails with "can't find file to patch". Handled with `stripLen = 2; extraPrefix = "src/";`.
2. **Missing import**: 3.2.3's `proxy.py` has no `import anyio` (the module gained one later in the 3.3 cycle), so the patched `anyio.CancelScope(shield=True)` line raises `NameError` inside `_on_session_exit` and turns the teardown error into a different failure. `postPatch` inserts the import; `anyio` is already a runtime dependency of the package, so no input is added.

Verified with a full nix build at the rev the channel broke on (`08d3a97586f6`):

```
before: 3 failed, 4707 passed, 2 skipped, 68 deselected, 14 xfailed
after:  0 failed, 4710 passed, 2 skipped, 68 deselected, 14 xfailed
```

So all five tests in `test_stateful_proxy_client.py` run and pass, instead of the three names (six nodeids) being deselected. Worth noting for anyone following the original comment: the fix first ships in **3.4.3**, not 3.4.0 — v3.4.0/3.4.1/3.4.2 predate the merge of #4363.
