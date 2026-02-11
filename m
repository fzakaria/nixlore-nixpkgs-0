From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/auto-cpufreq: "awk: command not found"
Date: Wed, 11 Feb 2026 19:21:35 +0000
Message-ID: <489509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489509
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Upon start, `auto-cpufreq` logs the following error:
```
Feb 11 20:12:57 laptop auto-cpufreq[46258]: Traceback (most recent call last):
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/bin/.auto-cpufreq-wrapped", line 9, in <module>
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     sys.exit(main())
Feb 11 20:12:57 laptop auto-cpufreq[46258]:              ~~~~^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1485, in __call__
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     return self.main(*args, **kwargs)
Feb 11 20:12:57 laptop auto-cpufreq[46258]:            ~~~~~~~~~^^^^^^^^^^^^^^^^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1406, in main
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     rv = self.invoke(ctx)
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1269, in invoke
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     return ctx.invoke(self.callback, **ctx.params)
Feb 11 20:12:57 laptop auto-cpufreq[46258]:            ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 824, in invoke
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     return callback(*args, **kwargs)
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/bin/auto_cpufreq.py", line 153, in main
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     set_autofreq()
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     ~~~~~~~~~~~~^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/core.py", line 690, in set_autofreq
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     set_performance()
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     ~~~~~~~~~~~~~~~^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/core.py", line 588, in set_performance
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     set_frequencies()
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     ~~~~~~~~~~~~~~~^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]:   File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/core.py", line 392, in set_frequencies
Feb 11 20:12:57 laptop auto-cpufreq[46258]:     set_frequencies.max_limit = int(getoutput(f"cpufreqctl.auto-cpufreq --frequency-max-limit"))
Feb 11 20:12:57 laptop auto-cpufreq[46258]:                                 ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 11 20:12:57 laptop auto-cpufreq[46258]: ValueError: invalid literal for int() with base 10: '/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/bin/cpufreqctl.auto-cpufreq: line 211: awk: command not found\n'
```
The service keeps running, but it is unclear whether it is still working as intended.

### Steps to reproduce

Set `services.auto-cpufreq.enable` to `true` and rebuild.

### Expected behaviour

No error is reported.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
dani@laptop ~/P/Flake (main)> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`
```
### Notify maintainers

@nicoonoclaste

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489509
