From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 16:12:50 +0000
Message-ID: <540017.rc3553124336@nixpkgs.nixlore.dev>
In-Reply-To: <540017.patch.aead86a3b854@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev> <540017.patch.aead86a3b854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#discussion_r3553124336
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
> @@ -8,23 +8,15 @@
> [...]
> -    og_tmpdir = os.environ.get("TMPDIR")
> -
> +def tempfile_tempdir(path: str) -> typing.Generator[None]:
> +    Path(path).mkdir(exist_ok=True)
>      try:
> -        os.environ["TMPDIR"] = str(path)
> -        assert Path(tempfile.gettempdir()) == path
> +        og_tmpdir = tempfile.tempdir

nit: IMO, it's slightly better practice to put this outside of the `try`. Imagine a scenario where `tempfile.tempdir` crashes (perhaps with an `AttributeError`): we'd go on to the `finally` block and crash *again* due to a reference to the unbound `og_tmpdir`.

For example:

`demo.py`:
```python
import tempfile

try:
    og_tmpdir = tempfile.oops
finally:
    tempfile.tempdir = og_tmpdir
```
```console
$ python3 demo.py
Traceback (most recent call last):
  File "/tmp/demo.py", line 4, in <module>
    og_tmpdir = tempfile.oops
                ^^^^^^^^^^^^^
AttributeError: module 'tempfile' has no attribute 'oops'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/tmp/demo.py", line 6, in <module>
    tempfile.tempdir = og_tmpdir
                       ^^^^^^^^^
NameError: name 'og_tmpdir' is not defined
```
I think `mypy` should give you a "possibly unbound" error in the finally.
