From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.42.0 -> 1.43.0
Date: Tue, 27 Oct 2026 00:36:13 +0000
Message-ID: <558056.c6430747814@nixpkgs.nixlore.dev>
In-Reply-To: <558056@nixpkgs.nixlore.dev>
References: <558056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558056#issuecomment-6430747814
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Claude's Review: the diff is just the version and src hash, and `ldc` itself builds per the nixpkgs-review report.

The same report shows two dependents failing on x86_64-linux: `btdu` and `inochi-creator`.

**`btdu`: caused by this bump.** It built under ldc 1.42 (see the review for #546711), and I reproduced the failure with ldc 1.43.0 from this PR. It fails in the vendored `ae 0.0.3701` dub dependency:

```
ae/sys/cmd.d(251,25): Error: no property `pipe` for `data` of type `const(void)[]`
    auto result = data.pipe(args);
ae/sys/cmd.d(179,5):  Candidates are: pipe(T, Params...)(in T[] input, Params params)
  with T = void ... must satisfy the following constraint: !hasIndirections!T
```

The same error occurs at line 273. The 1.43 frontend appears to reject `T = void` for that constraint, so `btdu` probably needs a newer `ae` in its `dub-lock.json`. I haven't checked whether one exists.

**`inochi-creator`:** it also failed in the review for #546711 (1.41 -> 1.42), so it looks pre-existing. I didn't rebuild it.

The report only covers x86_64-linux, so aarch64-linux and Darwin results aren't shown.
