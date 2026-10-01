From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python313: 3.13.15 -> 3.13.16; python314: 3.14.7 -> 3.14.8
Date: Thu, 01 Oct 2026 21:44:20 +0000
Message-ID: <569174.c5941283465@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174#issuecomment-5941283465
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sphinx` may need some help to address a regression.

```
________________________________ test_cfunction ________________________________
[gw15] linux -- Python 3.13.16 /nix/store/77bavsq4vwjzcqwkl36dicb04cx8aawc-python3-3.13.16/bin/python3.13

    def test_cfunction() -> None:
        actual = do_autodoc('function', 'time.asctime')
>       assert actual == [
            '',
            '.. py:function:: asctime([tuple]) -> string',
            '   :module: time',
            '',
            "   Convert a time tuple to a string, e.g. 'Sat Jun 06 16:26:11 1998'.",
            '   When the time tuple is not present, current time as returned by localtime()',
            '   is used.',
            '',
        ]
E       AssertionError: assert ['', '.. py:f...ltime()', ...] == ['', '.. py:f...ltime()', ...]
E         
E         At index 1 diff: '.. py:function:: asctime([time_tuple]) -> string' != '.. py:function:: asctime([tuple]) -> string'
E         Use -v to get more diff

tests/test_ext_autodoc/test_ext_autodoc_autofunction.py:126: AssertionError
```

 - https://github.com/python/cpython/commit/e4046ce6f2a8858a65265046b1aca36ea6ffd304

A quick fix could be to use the same fix as for `pypy`, skip the test that is checking internals of how python is made.

(Disclosure: ran against 26.05)

* * *

**EDIT**: See also: https://github.com/sphinx-doc/sphinx/pull/14683
