From: "RogueOneEcho" <RogueOneEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: 0.26.0 -> 0.27.0
Date: Sun, 01 Mar 2026 16:07:31 +0000
Message-ID: <495393.c3980363511@nixpkgs.nixlore.dev>
In-Reply-To: <495393@nixpkgs.nixlore.dev>
References: <495393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495393#issuecomment-3980363511
X-GitHub-Login: RogueOneEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the hardcoded `sox_ng` in `FlacGenerator`  the test sample generator now detects whether to use `sox` or `sox_ng`.

https://github.com/RogueOneEcho/caesura/blob/e33196a8e6b1cbbb547123575adab208c7bb4c40/crates/core/src/utils/testing/samples/flac_generator.rs#L215-L220

I've verified locally that building `e33196a` with nixpkgs using classic `sox` passes all 299 tests (0 failed, 6 ignored).

```
version = "0.27.1"
hash = "sha256-G6S8e656ocRsvT99Zd2nzhwuiUJYioCOUmt7DCBSyBk=";
```

Once CI succeeds this will be available as `v0.27.1`

https://github.com/RogueOneEcho/caesura/actions/runs/22547115971
