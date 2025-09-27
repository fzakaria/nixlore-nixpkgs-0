From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hushboard: unstable-2021-03-17 -> 0-unstable-2024-04-28, move to by-name
Date: Sat, 27 Sep 2025 13:31:45 +0000
Message-ID: <446600.r3274937258@nixpkgs.nixlore.dev>
In-Reply-To: <446600@nixpkgs.nixlore.dev>
References: <446600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446600#pullrequestreview-3274937258
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm happy with this PR, but regret to note that the package has broken at some point in the past:
```pytb
Traceback (most recent call last):
  File "/nix/store/5sw2vr78hl0c423ayzcbqal45bqs3bfc-hushboard-0-unstable-2024-04-28/bin/...hushboard-wrapped-wrapped-wrapped", line 6, in <module>
    from hushboard.__main__ import main
  File "/nix/store/5sw2vr78hl0c423ayzcbqal45bqs3bfc-hushboard-0-unstable-2024-04-28/lib/python3.13/site-packages/hushboard/__main__.py", line 7, in <module>
    from . import pulsectl
  File "/nix/store/5sw2vr78hl0c423ayzcbqal45bqs3bfc-hushboard-0-unstable-2024-04-28/lib/python3.13/site-packages/hushboard/pulsectl.py", line 334, in <module>
    class Pulse(object):
    ...<558 lines>...
    			except c.pa.CallError as err: raise PulseOperationInvalid(err.args[-1])
  File "/nix/store/5sw2vr78hl0c423ayzcbqal45bqs3bfc-hushboard-0-unstable-2024-04-28/lib/python3.13/site-packages/hushboard/pulsectl.py", line 604, in Pulse
    card_profile_set_by_index = _pulse_method_call(
    	c.pa.context_set_card_profile_by_index, lambda profile_name: profile_name )
  File "/nix/store/5sw2vr78hl0c423ayzcbqal45bqs3bfc-hushboard-0-unstable-2024-04-28/lib/python3.13/site-packages/hushboard/pulsectl.py", line 596, in _pulse_method_call
    func_args = list(inspect.getargspec(func or (lambda: None)))
                     ^^^^^^^^^^^^^^^^^^
AttributeError: module 'inspect' has no attribute 'getargspec'. Did you mean: 'getargs'?
```
I guess we need to pull in https://github.com/stuartlangridge/hushboard/pull/30. Happy to do that in a follow-up PR though.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446600`
Commit: `0fac624134b1e9828dac928b838a783ececd28d8`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hushboard
- hushboard.dist

Reviewed-by: keysmashes <keysmashes@users.noreply.github.com>
