From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-cpufreq: add gawk to propagatedBuildInputs
Date: Mon, 09 Feb 2026 18:42:54 +0000
Message-ID: <488076.c3873329481@nixpkgs.nixlore.dev>
In-Reply-To: <488076@nixpkgs.nixlore.dev>
References: <488076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488076#issuecomment-3873329481
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When we do not do it auto-cpufreq fails and does not have any effect.
>
> Can you provide details/output about how its failing @mBornand ?

Yes, `auto-cpufreq` executes `gawk` to determine some parameters.

From journalctl:
```
Traceback (most recent call last):
  File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/bin/.auto-cpufreq-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1485, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1406, in main
    rv = self.invoke(ctx)
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1269, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 824, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/bin/auto_cpufreq.py", line 153, in main
    set_autofreq()
    ~~~~~~~~~~~~^^
  File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/core.py", line 693, in set_autofreq
    set_powersave()
    ~~~~~~~~~~~~~^^
  File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/core.py", line 475, in set_powersave
    set_frequencies()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/lib/python3.13/site-packages/auto_cpufreq/core.py", line 392, in set_frequencies
    set_frequencies.max_limit = int(getoutput(f"cpufreqctl.auto-cpufreq --frequency-max-limit"))
                                ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: invalid literal for int() with base 10: '/nix/store/99qnicsbs718y7zcy2vbr40xw31qiwnb-python3.13-auto-cpufreq-3.0.0/bin/cpufreqctl.auto-cpufreq: line 211: awk: command not found\n'
```
