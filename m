From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sun, 01 Feb 2026 13:58:39 +0000
Message-ID: <476518.c3831093465@nixpkgs.nixlore.dev>
In-Reply-To: <476518@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#issuecomment-3831093465
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Macbucheron1 I believe the PR is good to get merged, just testing the import inside `nixpkgs-review` environment led to this error during the import check :
```nix
  pythonImportsCheck = [ "supabase_auth" ];
```
```python
>>> import supabase_auth
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import supabase_auth
  File "/nix/store/13sbdpkg8kx2k0ib2gy3qcixd3y726c0-python3.14-supabase-auth-2.27.0/lib/python3.14/site-packages/supabase_auth/__init__.py", line 3, in <module>
    from ._async.gotrue_admin_api import AsyncGoTrueAdminAPI  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/13sbdpkg8kx2k0ib2gy3qcixd3y726c0-python3.14-supabase-auth-2.27.0/lib/python3.14/site-packages/supabase_auth/_async/gotrue_admin_api.py", line 7, in <module>
    from ..helpers import (
    ...<4 lines>...
    )
  File "/nix/store/13sbdpkg8kx2k0ib2gy3qcixd3y726c0-python3.14-supabase-auth-2.27.0/lib/python3.14/site-packages/supabase_auth/helpers.py", line 16, in <module>
    from pydantic import BaseModel, TypeAdapter, ValidationError
  File "/nix/store/20lp1cghjqia46hny4z1vdhixs32lf6n-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/__init__.py", line 5, in <module>
    from ._migration import getattr_migration
  File "/nix/store/20lp1cghjqia46hny4z1vdhixs32lf6n-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_migration.py", line 4, in <module>
    from pydantic.warnings import PydanticDeprecatedSince20
  File "/nix/store/20lp1cghjqia46hny4z1vdhixs32lf6n-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/warnings.py", line 5, in <module>
    from .version import version_short
  File "/nix/store/20lp1cghjqia46hny4z1vdhixs32lf6n-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/version.py", line 7, in <module>
    from pydantic_core import __version__ as __pydantic_core_version__
  File "/nix/store/96lz4h7yp764j3a6jqn3wjkw4axnrx6x-python3.14-pydantic-core-2.41.5/lib/python3.14/site-packages/pydantic_core/__init__.py", line 8, in <module>
    from ._pydantic_core import (
    ...<21 lines>...
    )
ModuleNotFoundError: No module named 'pydantic_core._pydantic_core'
```
But since the build already does the import check, and it works, it is most likely my testing process that is wrong/isn't properly setup (as well as `pydantic` is already a dependency that is pulled by the derivation).
