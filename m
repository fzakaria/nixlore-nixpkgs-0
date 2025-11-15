From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 15:54:52 +0000
Message-ID: <461884.c3536617367@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536617367
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a somewhat minimal reproduction:
```sh
[nix-shell:~/nixpkgs]$ nix-build --eval-system x86_64-linux -E '
  with import ./. {};
  writers.writePython3Bin "py-writer-test" { libraries = [ python3Packages.requests ]; } "
import requests
print(\"WRITER OK\", requests.__file__)
"
'; result/bin/py-writer-test; head -1 result/bin/py-writer-test | cut -c3- | xargs -I% sh -c " % -c 'import sys; print(sys.path)'"
/nix/store/gvz74vz5vd1yk3w3hj1a982f7l7vws90-py-writer-test
Traceback (most recent call last):
  File "/home/builder/nixpkgs/result/bin/py-writer-test", line 3, in <module>
    import requests
ModuleNotFoundError: No module named 'requests'
['', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python313.zip', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/lib-dynload', '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/site-packages']

[nix-shell:~/nixpkgs]$ nix-build  -E '
  with import ./. {};
  writers.writePython3Bin "py-writer-test" { libraries = [ python3Packages.requests ]; } "
import requests
print(\"WRITER OK\", requests.__file__)
"
'; result/bin/py-writer-test; head -1 result/bin/py-writer-test | cut -c3- | xargs -I% sh -c " % -c 'import sys; print(sys.path)'"
/nix/store/6gg43sh3l5xs1z50m19a5y46ck2vj00v-py-writer-test
WRITER OK /nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13/site-packages/requests/__init__.py
['', '/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python313.zip', '/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13', '/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13/lib-dynload', '/nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env/lib/python3.13/site-packages']
```
As far as I can see, with `--eval-system x86_64-linux` the python environment gets built wrong.

Now this looks more like a problem with writers.writePython3Bin?
