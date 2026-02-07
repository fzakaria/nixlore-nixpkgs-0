From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.11 -> 3.13.12; python314: 3.14.2 -> 3.14.3
Date: Sat, 07 Feb 2026 13:13:24 +0000
Message-ID: <486806.c3864494859@nixpkgs.nixlore.dev>
In-Reply-To: <486806@nixpkgs.nixlore.dev>
References: <486806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486806#issuecomment-3864494859
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says b428db0f48114136aafab971f9295226a23a167c broke `python3Packages.tkinter` on `staging` as:

```
$ nix build --no-link -f. python3Packages.tkinter -L
...
python3.13-tkinter> OK (skipped=4)
python3.13-tkinter> EE...EEEEEE...EE..EEE...EEEEEE........................EEEE.EEEEEEEEEEEEEEEEEEEEEEEE.EEEEEEEEEEEEEEEE
python3.13-tkinter> ======================================================================
python3.13-tkinter> ERROR: setUpClass (test.test_tkinter.test_colorchooser.ChooserTest)
python3.13-tkinter> ----------------------------------------------------------------------
python3.13-tkinter> Traceback (most recent call last):
python3.13-tkinter>   File "/build/Python-3.13.12/Lib/test/test_tkinter/test_colorchooser.py", line 17, in setUpClass
python3.13-tkinter>     AbstractTkTest.setUpClass.__func__(cls)
python3.13-tkinter>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
python3.13-tkinter>   File "/build/Python-3.13.12/Lib/test/test_tkinter/support.py", line 23, in setUpClass
python3.13-tkinter>     assert cls.wantobjects == int(support.get_resource_value('wantobjects'))
python3.13-tkinter>                               ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-tkinter> TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
python3.13-tkinter>
```
