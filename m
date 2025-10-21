From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.ovito: init at 3.14.1
Date: Tue, 21 Oct 2025 15:39:01 +0000
Message-ID: <452864.c3427314891@nixpkgs.nixlore.dev>
In-Reply-To: <452864@nixpkgs.nixlore.dev>
References: <452864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452864#issuecomment-3427314891
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong, my bad. I bumped the version as requested (both in the code and in the PR title/commit messages).
Importing `ovito3.14.1` in `python312` results in the following runtime error:
```
>>> import ovito
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/17kwayrsv0607l9j0pcbfa5dk66bkk46-python3-3.12.11-env/lib/python3.12/site-packages/ovito/__init__.py", line 22, in <module>
    import ovito._extensions
  File "/nix/store/17kwayrsv0607l9j0pcbfa5dk66bkk46-python3-3.12.11-env/lib/python3.12/site-packages/ovito/_extensions/__init__.py", line 6, in <module>
    importlib.import_module(modinfo.name)
  File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/17kwayrsv0607l9j0pcbfa5dk66bkk46-python3-3.12.11-env/lib/python3.12/site-packages/ovito/_extensions/anari.py", line 2, in <module>
    import ovito._extensions.pyscript
  File "/nix/store/17kwayrsv0607l9j0pcbfa5dk66bkk46-python3-3.12.11-env/lib/python3.12/site-packages/ovito/_extensions/pyscript.py", line 2, in <module>
    import ovito.plugins.PyScript
  File "/nix/store/17kwayrsv0607l9j0pcbfa5dk66bkk46-python3-3.12.11-env/lib/python3.12/site-packages/ovito/plugins/__init__.py", line 87, in <module>
    import ovito.plugins.ovito_bindings
ImportError: /nix/store/17kwayrsv0607l9j0pcbfa5dk66bkk46-python3-3.12.11-env/lib/python3.12/site-packages/ovito/plugins/ovito_bindings.so: undefined symbol: PyDict_GetItemStringRef
```
I got rid of it by adding `disabled = pythonOlder "3.13"`, although I am not sure that's the right way to deal with it.

I am currently testing your solution for the different wheels, as there seem to be a problem. For instange, for manylinux, the URL resulting from your snippet is:

https://files.pythonhosted.org/packages/cp313/o/ovito/ovito-3.14.1-cp313-cp313-manylinux2014_x86_64.whl (nonexistent)

Instead of:

https://files.pythonhosted.org/packages/76/6e/d9d636c5d6590f14cee5f9b4865f913a49f53bfc7f44104a33fc7233fa6f/ovito-3.14.1-cp313-cp313-manylinux_2_28_x86_64.whl
