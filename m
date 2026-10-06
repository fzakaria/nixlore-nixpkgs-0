From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: disable test that throws an exception deliberately
Date: Tue, 06 Oct 2026 01:34:06 +0000
Message-ID: <570694.c6007508097@nixpkgs.nixlore.dev>
In-Reply-To: <570694@nixpkgs.nixlore.dev>
References: <570694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570694#issuecomment-6007508097
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > huh this is odd the tests have always passed for me, can you help me understand how to replicate the failure?
> 
>     1. Check out current master (unstable)
> 
>     2. Build the package: `nix-build -A fittrackee`
> 
>     3. Observe:
> 
> 
> > =========================== short test summary info ============================
> > FAILED fittrackee/tests/users/test_users_utils.py::TestDecodeUserToken::test_it_raises_error_when_token_body_is_invalid - jwt.exceptions.DecodeError: Invalid payload padding
> > =========== 1 failed, 3820 passed, 120 warnings in 534.14s (0:08:54) ===========

Ah ok I guess an underlying library has changed the exception raised as it's not looking for a DecodeError

https://codeberg.org/FitTrackee/FitTrackee/src/tag/v1.3.5/fittrackee/tests/users/test_users_utils.py#L279-L283

Taking a look now
