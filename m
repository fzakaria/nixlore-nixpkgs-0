From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq: 2.0.1 -> 2.1.0
Date: Mon, 25 May 2026 14:37:40 +0000
Message-ID: <524033.c4535070815@nixpkgs.nixlore.dev>
In-Reply-To: <524033@nixpkgs.nixlore.dev>
References: <524033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524033#issuecomment-4535070815
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on the `nixpkgs-review` failure:

I re-tested the same failing reverse dependency against current `origin/master`, where `python3Packages.dramatiq` is still `2.0.1`. The same two attributes fail there as well on `aarch64-darwin`:

- `python313Packages.dramatiq-abort`
- `python314Packages.dramatiq-abort`

Both fail in the same test, `tests/test_abortable.py::test_abort_polling`, with `StubBroker.join(...)` re-raising `dramatiq_abort.abort_manager.Abort`.

Command used from a temporary worktree at `origin/master`:

```console
nix-build -A python313Packages.dramatiq-abort -A python314Packages.dramatiq-abort --no-out-link --keep-going
```

So the `dramatiq-abort` failures shown by `nixpkgs-review` do not appear to be a regression from this `dramatiq` 2.1.0 update; they reproduce against the existing 2.0.1 package on current master.
