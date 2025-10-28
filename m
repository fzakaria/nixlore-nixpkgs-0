From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Tue, 28 Oct 2025 20:12:32 +0000
Message-ID: <455663.c3458290022@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3458290022
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's reproducible using seemingly any Vulnix command:
```
$ vulnix $(nix-instantiate '<nixpkgs>' --attr hello)
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
Traceback (most recent call last):
  File "/nix/store/1xcg5z72dap0b03mxj13hnk2yh8b59jg-vulnix-1.12.1/bin/.vulnix-wrapped", line 6, in <module>
    from vulnix.main import main
  File "/nix/store/1xcg5z72dap0b03mxj13hnk2yh8b59jg-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/main.py", line 27, in <module>
    from .nvd import DEFAULT_CACHE_DIR, DEFAULT_MIRROR, NVD
  File "/nix/store/1xcg5z72dap0b03mxj13hnk2yh8b59jg-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/nvd.py", line 11, in <module>
    import transaction
  File "/nix/store/qm560s7djh71z5r1wy80rd6b9sljyijj-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/__init__.py", line 21, in <module>
    from transaction._transaction import Transaction  # noqa: F401 unused import
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qm560s7djh71z5r1wy80rd6b9sljyijj-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/_transaction.py", line 22, in <module>
    from zope.interface import implementer
ModuleNotFoundError: No module named 'zope.interface'
```
```
$ vulnix --help
Traceback (most recent call last):
  File "/nix/store/1xcg5z72dap0b03mxj13hnk2yh8b59jg-vulnix-1.12.1/bin/.vulnix-wrapped", line 6, in <module>
    from vulnix.main import main
  File "/nix/store/1xcg5z72dap0b03mxj13hnk2yh8b59jg-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/main.py", line 27, in <module>
    from .nvd import DEFAULT_CACHE_DIR, DEFAULT_MIRROR, NVD
  File "/nix/store/1xcg5z72dap0b03mxj13hnk2yh8b59jg-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/nvd.py", line 11, in <module>
    import transaction
  File "/nix/store/qm560s7djh71z5r1wy80rd6b9sljyijj-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/__init__.py", line 21, in <module>
    from transaction._transaction import Transaction  # noqa: F401 unused import
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qm560s7djh71z5r1wy80rd6b9sljyijj-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/_transaction.py", line 22, in <module>
    from zope.interface import implementer
ModuleNotFoundError: No module named 'zope.interface'
```
