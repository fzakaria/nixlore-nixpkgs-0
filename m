From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: investigate usage of `unittest`
Date: Mon, 17 Aug 2026 17:42:25 +0000
Message-ID: <550532.c5318288467@nixpkgs.nixlore.dev>
In-Reply-To: <550532@nixpkgs.nixlore.dev>
References: <550532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550532#issuecomment-5318288467
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My PR #525430 adds structural argument construction for `unittestCheckHook`, as well as `enabledTests` and `disabledTests` support.
- #525430

It does have some limitation compared to `pytestCheckHook`, such as its inability to handle `disabledTests` when `enabledTests` is specified non-`null`, doesn't support `disabledTestPaths`, etc., but it covers important features `unittest` provides.

I'm not inclined to migrate `unittest`-tested projects to use `pytestCheckHook`.
`unittest` is a Python Standard Library module, which doesn't bring extra dependencies as `pytest` does.
In addition, pytest being compatible with test cases defined for unittest doesn't mean it is fully compatible with unittest (as [the current Nixpkgs Reference Manual section](https://nixos.org/manual/nixpkgs/unstable/#using-unittestcheckhook) claims to).
Having a unittest-specific workflow allows us to replicate upstream configuration.
