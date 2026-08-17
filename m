From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Mon, 17 Aug 2026 13:08:58 +0000
Message-ID: <551321.rc3796618849@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792191905@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792191905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796618849
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -106,21 +106,28 @@ def make_command(args: list) -> str:
> [...]
> -
>      Has a default timeout of 15 minutes which can be modified.
>      The ``timeout_seconds`` argument is deprecated. Use ``timeout`` instead.
> +
> +    The function receives the time remaining, or None for an unbounded retry.
> +    The timeout is checked between calls, so a call which started before the
> +    deadline may finish after it.
> +    A timeout less than or equal to zero makes no call.

I think there are 3 distinct things here:
1. whether zero or `None` is the appropriate encoding for no timeout
2. whether zero[^1] or negative numbers are valid timeout values
3. what should happen once the timeout is reached

My justifications were:
1. Python stdlib uses `None` for no timeout, e.g. `subprocess.run`, `concurrent.futures.Future.run`, `threading.Condition.wait`. While `0` means a zero-length timeout.
2. Python stdlib doesn't handle non-positives specially or reject them, the doc says:
   > A timeout may be specified in seconds

   And zero or negatives simply timeout immediately. In our case, `retry` words that explicitly.
3. We raise `RequestedAssertionFailed` for a timeout, regardless of if the input is non-zero or not:
   ```
   RequestedAssertionFailed: action timed out after 0.00 seconds (timeout=-2.0)
   ```
   which is consistent with how the stdlib behaves:
   ```
   subprocess.TimeoutExpired: Command '['python', '-c', "print('hello')"]' timed out after -2 seconds
   ```

[^1]: as a literal value, assuming no timeout is encoded with None
