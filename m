From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.61.0 -> 0.68.0
Date: Thu, 16 Jul 2026 11:07:29 +0000
Message-ID: <542243.c4991116801@nixpkgs.nixlore.dev>
In-Reply-To: <542243@nixpkgs.nixlore.dev>
References: <542243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542243#issuecomment-4991116801
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we should stop running nono's tests, because it looks like quite a maintenance burden.

It is a bit of a pain but there's a lot of other tests and they run pretty quick. If we can keep them it'd be ideal.

---

for the tests that want `/bin/cat` can we `substituteInPlace` or do other parts e.g. nono policy require exact `/bin/cat`?

---

The logs from drupol's GHA run

```
  nono> 
  nono> failures:
  nono> 
  nono> ---- tool_sandbox::macos::tests::executable_shape_baseline_grants_env_shebang_target_interpreter stdout ----
  nono> Error: PathCanonicalization { path: "/usr/bin/env", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
  nono> 
  nono> ---- tool_sandbox::macos::tests::macos_runtime_baseline_does_not_grant_system_volumes_data stdout ----
  nono> Error: PathCanonicalization { path: "/usr/share/locale", source: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" } }
  nono> 
  nono> 
  nono> failures:
  nono>     tool_sandbox::macos::tests::executable_shape_baseline_grants_env_shebang_target_interpreter
  nono>     tool_sandbox::macos::tests::macos_runtime_baseline_does_not_grant_system_volumes_data
  nono> 
  nono> test result: FAILED. 1667 passed; 2 failed; 0 ignored; 0 measured; 15 filtered out; finished in 2.72s
  nono> 
  nono> error: test failed, to rerun pass `-p nono-cli --bin nono`

```
