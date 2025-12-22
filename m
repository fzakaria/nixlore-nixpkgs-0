From: "freelock" <freelock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_mailman_3.3.9_=E2=86=92_3.3.10?=
Date: Mon, 22 Dec 2025 22:13:22 +0000
Message-ID: <473422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473422
X-GitHub-Login: freelock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

mailman

### Upstream version

3.3.10

### Nixpkgs version

3.3.9

### Changelog

_No response_

### Additional context

I'm getting errors when trying to use certain screens in Postorious (web admin), and in the systemd journal, it's giving me fatal errors:

Dec 22 01:19:08 mail04 mailman[53492]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/model/pending.py", line 164, in evict
Dec 22 01:19:08 mail04 mailman[53492]:     if pending.expiration_date < right_now:
Dec 22 01:19:08 mail04 mailman[53492]:        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Dec 22 01:19:08 mail04 mailman[53492]: TypeError: can't compare offset-naive and offset-aware datetimes
Dec 22 01:19:09 mail04 mailman[53503]: Dec 22 01:19:09 2025 (53503) task runner started.
Dec 22 01:19:09 mail04 mailman[53503]: Traceback (most recent call last):
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/3bi498zk8d7ky8gvix3a63irpkln1x80-python3.13-mailman-3.3.9/bin/runner", line 8, in <module>
Dec 22 01:19:09 mail04 mailman[53503]:     sys.exit(main())
Dec 22 01:19:09 mail04 mailman[53503]:              ~~~~^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/click/core.py", line 1442, in __call__
Dec 22 01:19:09 mail04 mailman[53503]:     return self.main(*args, **kwargs)
Dec 22 01:19:09 mail04 mailman[53503]:            ~~~~~~~~~^^^^^^^^^^^^^^^^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/click/core.py", line 1363, in main
Dec 22 01:19:09 mail04 mailman[53503]:     rv = self.invoke(ctx)
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/click/core.py", line 1226, in invoke
Dec 22 01:19:09 mail04 mailman[53503]:     return ctx.invoke(self.callback, **ctx.params)
Dec 22 01:19:09 mail04 mailman[53503]:            ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/click/core.py", line 794, in invoke
Dec 22 01:19:09 mail04 mailman[53503]:     return callback(*args, **kwargs)
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/click/decorators.py", line 34, in new_func
Dec 22 01:19:09 mail04 mailman[53503]:     return f(get_current_context(), *args, **kwargs)
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/bin/runner.py", line 188, in main
Dec 22 01:19:09 mail04 mailman[53503]:     runner.run()
Dec 22 01:19:09 mail04 mailman[53503]:     ~~~~~~~~~~^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/core/runner.py", line 139, in run
Dec 22 01:19:09 mail04 mailman[53503]:     self._do_periodic()
Dec 22 01:19:09 mail04 mailman[53503]:     ~~~~~~~~~~~~~~~~~^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/database/transaction.py", line 50, in wrapper
Dec 22 01:19:09 mail04 mailman[53503]:     rtn = function(*args, **kws)
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/runners/task.py", line 61, in _do_periodic
Dec 22 01:19:09 mail04 mailman[53503]:     self._evict_pendings()
Dec 22 01:19:09 mail04 mailman[53503]:     ~~~~~~~~~~~~~~~~~~~~^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/runners/task.py", line 83, in _evict_pendings
Dec 22 01:19:09 mail04 mailman[53503]:     pendings.evict()
Dec 22 01:19:09 mail04 mailman[53503]:     ~~~~~~~~~~~~~~^^
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/database/transaction.py", line 106, in wrapper
Dec 22 01:19:09 mail04 mailman[53503]:     return function(args[0], config.db.store, *args[1:], **kws)
Dec 22 01:19:09 mail04 mailman[53503]:   File "/nix/store/znn77p5xkyway0727ljk5bjwbwv75xy3-python3-3.13.9-env/lib/python3.13/site-packages/mailman/model/pending.py", line 164, in evict
Dec 22 01:19:09 mail04 mailman[53503]:     if pending.expiration_date < right_now:
Dec 22 01:19:09 mail04 mailman[53503]:        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Dec 22 01:19:09 mail04 mailman[53503]: TypeError: can't compare offset-naive and offset-aware datetimes
Dec 22 01:19:10 mail04 mailman[53174]: Dec 22 01:19:10 2025 (53174) Runner task reached maximum restart limit of 10, not restarting.

... it sounds like somewhere in here it's getting a date object from postgres with a timezone offset and trying to compare to a date object with no timezone object, and Python 3.13 now makes this a fatal error.

Mailman 3.3.10 is supposed to fix Python 3.13 compatibility - I see that the nixpkgs mailman config has backported some fixes, but perhaps there are more?

### Notify maintainers

@qyliss

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473422
