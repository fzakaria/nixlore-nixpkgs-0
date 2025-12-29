From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Use pytest assertion rewriting
Date: Mon, 29 Dec 2025 12:00:14 +0000
Message-ID: <474613.c3696338120@nixpkgs.nixlore.dev>
In-Reply-To: <474613@nixpkgs.nixlore.dev>
References: <474613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474613#issuecomment-3696338120
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I wanted to do this a few months ago and just revisited my reasoning (the plus-side is quite obvious -- pytest-style assertions are pretty nice):

* the one codebase at my then-employer that also used pytest assertion-rewrites did far more ast magic before, but given your patch I do wonder if that was relevant to pytest or something else on top.
* as you mentioned, we'd have to rely on an undocumented, internal API. While your patch is quite minimal, I'd feel a little uneasy to recommend `assert` as the preferred style of writing assertions since we'd have nothing if the API ever changes in a way that we cannot keep it in the codebase.

Because of point two, I'd still be soft :-1: because of the above: if we recommend `assert` again, this should be sufficiently stable which IMHO contradicts using internal/undocumented APIs.

CCing @k900 @bew @roberth who were also involved discussing and/or implementing this for further opinions.

----

That being said, if the rest prefers this approach, the following things need fixing in this PR:

* re-target against `staging-nixos` as this rebuilds all tests (see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests)
* we skip traces for `RequestedAssertionFailed` (the exception used by `machine.succeed()` and `t.assert*`) to not include traces from the framework as this is an exception that represents errors in the test-framework. This is seemingly broken by this patch (I think you have to filter for traces containing `testScript` instead of `<string>` now). Also, make sure to filter out traces for pytest-assert: IMHO there's no reason to include any traces from the framework for the same reason.

https://github.com/user-attachments/assets/aa81c292-9064-436d-8ef6-7a4037498a2c

* I wonder if we can get nicer colors than what we currently get? Optional as this is also not the case for the current implementation.
