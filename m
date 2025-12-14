From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: `retry` function `timeout` parameter is a tries counter
Date: Sun, 14 Dec 2025 18:27:33 +0000
Message-ID: <470809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470809
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The [NixOS test driver machine `retry` function](https://github.com/l0b0/nixpkgs/blob/5fd28d320f7ba140d5e028849ed209abddd4e1d4/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L96-L96) has a `timeout` parameter, but it's not actually a timeout. Instead, it runs the given callable `timeout` times with a one second delay between them, so it's actually a tries counter.

I ran into this when writing a test which uses OCR, which seems to take a long time.

### Steps to reproduce

Run `machine.retry(some_expensive_function)` and observe it taking much more than 900 seconds to complete.

### Expected behaviour

The function should time out after `timeout` seconds, default 900.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

We could fix this in at least these ways:

1. Change the `timeout` parameter to something like `max_tries`. This fixes the semantics of the parameter, but has the obvious downside of changing the API.
1. Save the start time, run the function in an infinite loop, and `raise RequestedAssertionFailed(…)` inside the loop once we  reach the timeout. This keeps the current API, but changes the underlying logic. Anyone currently running with a low timeout value and an expensive function call might get bitten by this change.
1. Create a new retry method with a "real" timeout and phase out the old method over time. This has the advantage of allowing a gradual migration, but doesn't fix the original issue (so people might still be confused), and clutters the API.

I'd also add another parameter like `retry_delay: float = 1.0`, because one second is a lot of time, and sometimes a millisecond retry delay (or even a busy loop, with `retry_delay=0.0`) is justified.

What do you think?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251208.addf7cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/98mad1s6hrryyflb6qf6hd4xyb8r7cy4-source`


### Notify maintainers

@tfc 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470809
