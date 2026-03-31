From: "praseodym" <praseodym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Tue, 31 Mar 2026 13:25:51 +0000
Message-ID: <455663.c4162635663@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-4162635663
X-GitHub-Login: praseodym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seeing this issue:
```
> sudo nix-channel --list
nixos https://channels.nixos.org/nixos-25.11

> nix-shell -p vulnix

[nix-shell:~]$ vulnix
Traceback (most recent call last):
  File "/nix/store/rclnmcycl1z0pr0jq3bv7135s6fxb94i-vulnix-1.12.1/bin/.vulnix-wrapped", line 6, in <module>
    from vulnix.main import main
  File "/nix/store/rclnmcycl1z0pr0jq3bv7135s6fxb94i-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/main.py", line 27, in <module>
    from .nvd import DEFAULT_CACHE_DIR, DEFAULT_MIRROR, NVD
  File "/nix/store/rclnmcycl1z0pr0jq3bv7135s6fxb94i-vulnix-1.12.1/lib/python3.13/site-packages/vulnix/nvd.py", line 11, in <module>
    import transaction
  File "/nix/store/kgrdvrc500b819nx4yw92wk38gn6qmjh-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/__init__.py", line 21, in <module>
    from transaction._transaction import Transaction  # noqa: F401 unused import
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kgrdvrc500b819nx4yw92wk38gn6qmjh-python3.13-transaction-5.0/lib/python3.13/site-packages/transaction/_transaction.py", line 22, in <module>
    from zope.interface import implementer
ModuleNotFoundError: No module named 'zope.interface'
```
