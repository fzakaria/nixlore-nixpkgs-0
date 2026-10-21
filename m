From: "volkland" <volkland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3}: init
Date: Wed, 21 Oct 2026 07:01:06 +0000
Message-ID: <445219.c6310101342@nixpkgs.nixlore.dev>
In-Reply-To: <445219@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219#issuecomment-6310101342
X-GitHub-Login: volkland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, pysim breaks when installing because the cmd2 package was updated and lost a method `with_default_category`. The current [pysim requirements.txt](https://github.com/osmocom/pysim/commits/master/requirements.txt) requires a cmd2 version `<4` for that reason, but that is not yet reflected in nixpkgs.

Since this PR is quite old, should I superseed the pysim changes with a current revision in a new PR?

This is my build log:
<pre>
error: builder for '/nix/store/1hds4qz0gpq7190rm6wv377rygj6paj6-python3.13-pysim-unstable-2023-08-13.drv' failed with exit code 2;
       last 25 log lines:
       > pySim/filesystem.py:34: in <module>
       >     from cmd2 import CommandSet, with_default_category, with_argparser
       > E   ImportError: cannot import name 'with_default_category' from 'cmd2' (/nix/store/5f1kqq8l7gr0brrkdvg4ay0wp03g9chs-python3.13-cmd2-4.2.2/lib/python3.13/site-packages/cmd2/__init__.py)
       > _____________________ ERROR collecting tests/test_utils.py _____________________
       > ImportError while importing test module '/private/tmp/nix-build-python3.13-pysim-unstable-2023-08-13.drv-0/source/tests/test_utils.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/igbn577l0ylqad4ks9asxlprkjavfvg0-python3-3.13.16/lib/python3.13/importlib/__init__.py:88: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > tests/test_utils.py:6: in <module>
       >     from pySim.ts_31_102 import EF_SUCI_Calc_Info
       > pySim/ts_31_102.py:30: in <module>
       >     import pySim.ts_102_221
       > pySim/ts_102_221.py:24: in <module>
       >     from pySim.filesystem import *
       > pySim/filesystem.py:34: in <module>
       >     from cmd2 import CommandSet, with_default_category, with_argparser
       > E   ImportError: cannot import name 'with_default_category' from 'cmd2' (/nix/store/5f1kqq8l7gr0brrkdvg4ay0wp03g9chs-python3.13-cmd2-4.2.2/lib/python3.13/site-packages/cmd2/__init__.py)
       > =========================== short test summary info ============================
       > ERROR tests/test_apdu.py
       > ERROR tests/test_files.py
       > ERROR tests/test_utils.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ============================== 3 errors in 2.09s ===============================
       For full logs, run:
         nix-store -l /nix/store/1hds4qz0gpq7190rm6wv377rygj6paj6-python3.13-pysim-unstable-2023-08-13.drv
</pre>
