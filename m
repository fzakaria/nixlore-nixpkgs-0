From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Tue, 18 Aug 2026 09:15:37 +0000
Message-ID: <504917.c5326132473@nixpkgs.nixlore.dev>
In-Reply-To: <504917@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#issuecomment-5326132473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is darwin failing here? Maybe allowLocalNetworking?

```
failures:

---- poison::poison_client::test::success stdout ----

thread 'poison::poison_client::test::success' (72599) panicked at src/test_utils.rs:16:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- poison::poison_client::test::success_no_escape stdout ----

thread 'poison::poison_client::test::success_no_escape' (72600) panicked at src/test_utils.rs:16:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }


failures:
    poison::poison_client::test::success
    poison::poison_client::test::success_no_escape

test result: FAILED. 33 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.06s
```

It might be.  I'll take a look when I get a chance.
