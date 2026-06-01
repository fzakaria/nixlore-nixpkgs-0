From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Mon, 01 Jun 2026 08:37:26 +0000
Message-ID: <526277.c4590906341@nixpkgs.nixlore.dev>
In-Reply-To: <526277@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#issuecomment-4590906341
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do the `strings` dance instead of just sourcing the hook and printing out qtWrapperArgs?

Context

When I was iterating on the fix locally, I needed a "full" integration test with makeCWrapper, as my initial approach "fixed" the shell variables in the hook but resulted in args not being passed to makeCWrapper.

I wrote the test to align with my manual debugging method (inspecting the actual wrapper). And the test caught that what I thought was an internal `qtWrapperArgs` -> `qtWrapperArgsArray` copy was actually a breaking change.

Sourcing the hook and printing out `qtWrapperArgs` would catch that too, you're right. And in hindsight, now that I know `qtWrapperArgsArray` would be a breaking change it'd be much simpler to just read `qtWrapperArgs`, yes.

It would be slightly less coverage, in that it only asserts the expected array is produced; it wouldn't test that the array is used to produce the expected wrapper.

Even if we kept a `strings`-based test, checking the expected array is constructed would also be a valuable test in its own right.
