From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sat, 22 Aug 2026 23:05:01 +0000
Message-ID: <551321.rc3837225635@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792275776@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792275776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3837225635
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
> @@ -156,14 +160,23 @@ let
> [...]
> -                retry(window_is_visible)
> +                try:
> +                    retry(window_is_visible)
> +                except RequestedAssertionFailed:
> +                    machine.log(
> +                        f"Timed out matching {cls}. Last xdotool output: {last_stdout}"
> +                    )
> +                    raise

One thing I would like you to clarify is: are you strictly against introducing a backwards incompatibility or do you prefer keeping the current `last_try=True` behaviour because you think it is more useful?

That changes my response: If we are talking about full backwards compatibility, that means the correct timeout semantics and the new `timeout` argument will have to be hidden behind a flag, which makes it pretty useless overall. In that case, the 1st commit would end up mostly benefiting the handful of call-sites within the library itself; most leaf call-sites downstream won't know the flag exists, or won't bother setting it.

If we are okay with introducing a backwards incompatibility, along with related release notes and appropriate migration instructions, here is why I think `last_try` shouldn't be enabled by default:

- The current behaviour (`last_try` enabled) is undocumented, not obvious from the public interface and semantically wrong. Apart from always exceeding the time limit, it can also double the execution time of the function for pathological predicates like `screen_matches`.
- Cost/benefit of making `last_try` on vs off by default is not symmetrical, we are trading "strict timing guarantees" with an "easier diagnostics". The former is effective on all the call-sites with zero additional work, while the latter explicitly requires the predicate to utilize the `last_try` and branching on it.
- `last_try` is not the "correct" solution for the failure diagnostics anyway. As shown in 2e90548003fa9c6cc6f68870401bfa0a44a66433[^2], `last_try` like behaviour could be replicated on the call-site using nonlocal variables/closures, without explicitly recalling the predicate after the timeout and foregoing the correct semantics. But I understand why keeping it (behind a flag) might be preferable, to avoid each call-sites having to roll their own solution.
- The majority of the in-tree call-sites don't currently utilize `last_try` in their predicate[^1]:
  - 13 total internal `retry` calls in the `lib` itself and only 3 uses `last_try`
  - 26 total `retry` calls in the in-tree tests, of which only 7 uses `last_try`

[^1]: Note the numbers might be off by one, due to manual counting.
[^2]: `tty_matches`, `screen_matches`, `window_is_visible`
