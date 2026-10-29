From: "andreaserradev-gbj" <andreaserradev-gbj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fastmcp
Date: Thu, 29 Oct 2026 17:24:33 +0000
Message-ID: <580398.c6503652284@nixpkgs.nixlore.dev>
In-Reply-To: <580398@nixpkgs.nixlore.dev>
References: <580398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580398#issuecomment-6503652284
X-GitHub-Login: andreaserradev-gbj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction on the Hydra paragraph above, now that the evaluation has run: Hydra **does** reproduce it.

- Eval [1830780](https://hydra.nixos.org/eval/1830780) (rev `08d3a97586f6`, 2026-10-28 11:13 UTC) built this job, and build [351182714](https://hydra.nixos.org/build/351182714) finished **2026-10-28 11:42 UTC** with `buildstatus 1` — failed, drv `/nix/store/wkwhxmwi2lca2cmfj597y5l065hfh8qd-python3.13-fastmcp-3.2.3.drv`, byte-identical to the failure reported here. The cited successful build [350636200](https://hydra.nixos.org/build/350636200) is from eval 1830634 (2026-10-24), i.e. before the anyio bump reached the branch, so it never covered the broken combination.
- The channel (`nixos-26.05`) is still pinned at `08d3a97586f6`, so every consumer of `mcp-nixos` on the channel is still affected.

On the suggested fix: https://github.com/PrefectHQ/fastmcp/pull/4363 does not apply to 3.2.3 unmodified, for two reasons:

1. It edits `fastmcp_slim/fastmcp/server/providers/proxy.py` — the post-restructure layout (3.3.0+). On 3.2.3 the file is `src/fastmcp/server/providers/proxy.py`, so a plain `fetchpatch` fails with "can't find file to patch"; it needs `stripLen = 2; extraPrefix = "src/";`.
2. 3.2.3's `proxy.py` does not import `anyio`, so the patched `anyio.CancelScope(shield=True)` line raises `NameError` in `_on_session_exit` and merely replaces the `RuntimeError` with a different failure (`test_stateless_proxy` starts returning HTTP 500). The import must be added in `postPatch`.

With both applied, the package builds green at this rev: `0 failed, 4710 passed, 2 skipped, 68 deselected, 14 xfailed` (previously `3 failed, 4707 passed`). #580411 has been updated to carry that patch instead of deselecting the tests, so all five tests in `test_stateful_proxy_client.py` keep running.

Also, for anyone tracking the version gate: the fix first ships in **fastmcp 3.4.3**, not 3.4.0 — v3.4.0/3.4.1/3.4.2 were released before #4363 merged. On master the package is already 3.4.7, which is why master is unaffected.

Disclosure per the automation/AI policy: this comment was prepared with AI assistance and reviewed by the submitter.
