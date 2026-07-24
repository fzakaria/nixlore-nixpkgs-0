From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Fri, 24 Jul 2026 11:43:31 +0000
Message-ID: <521373.c5069468507@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-5069468507
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the update of setuptools (a0d82aa87667d55a44560f9f8e5e20d0660bf32e) broke the `fstar` package (and more precisely its z3-4.8.5 dependency):

~~~
File "/nix/store/pa3z0fx6pqmyli0chmpr8pqjhpzb8mm3-z3-4.8.5-python/lib/python3.14/site-packages/z3/__init__.py", line 1, in <module>
    from .z3 import *
File "/nix/store/pa3z0fx6pqmyli0chmpr8pqjhpzb8mm3-z3-4.8.5-python/lib/python3.14/site-packages/z3/z3.py", line 45, in <module>
    from . import z3core
File "/nix/store/pa3z0fx6pqmyli0chmpr8pqjhpzb8mm3-z3-4.8.5-python/lib/python3.14/site-packages/z3/z3core.py", line 5, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
~~~
