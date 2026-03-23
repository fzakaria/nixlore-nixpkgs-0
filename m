From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.5.2 -> 2.7.1
Date: Mon, 23 Mar 2026 12:06:12 +0000
Message-ID: <500609.r3991265051@nixpkgs.nixlore.dev>
In-Reply-To: <500609@nixpkgs.nixlore.dev>
References: <500609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500609#pullrequestreview-3991265051
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version constraint to the `python3Packages.nitropy` is not satisfied (https://github.com/Nitrokey/nitrokey-app2/blob/4686b5679496db8da8c6882be9b4f85f3aa4adbf/pyproject.toml#L36, `nitrokey = "^0.5.0-rc.1"`). There is no non-release candidate 0.5.0 yet.

The program fails at startup.
```
$ ./results/nitrokey-app2-x86_64-linux/bin/nitrokeyapp
Traceback (most recent call last):
  File "/nix/store/28nz8ca14dbpgywyq6p24w8dibjqhkvc-nitrokey-app2-2.6.0/bin/.nitrokeyapp-wrapped", line 6, in <module>
    from nitrokeyapp.__main__ import main
  File "/nix/store/28nz8ca14dbpgywyq6p24w8dibjqhkvc-nitrokey-app2-2.6.0/lib/python3.13/site-packages/nitrokeyapp/__main__.py", line 8, in <module>
    from nitrokeyapp.gui import GUI
  File "/nix/store/28nz8ca14dbpgywyq6p24w8dibjqhkvc-nitrokey-app2-2.6.0/lib/python3.13/site-packages/nitrokeyapp/gui.py", line 13, in <module>
    from nitrokeyapp.device_data import DeviceData
  File "/nix/store/28nz8ca14dbpgywyq6p24w8dibjqhkvc-nitrokey-app2-2.6.0/lib/python3.13/site-packages/nitrokeyapp/device_data.py", line 13, in <module>
    from nitrokeyapp.utils import should_use_ccid
  File "/nix/store/28nz8ca14dbpgywyq6p24w8dibjqhkvc-nitrokey-app2-2.6.0/lib/python3.13/site-packages/nitrokeyapp/utils.py", line 3, in <module>
    from nitrokey.trussed import should_default_ccid
ImportError: cannot import name 'should_default_ccid' from 'nitrokey.trussed' (/nix/store/s2z40gqnwrcghgnfwg3rvsf2bpaf75ch-python3.13-nitrokey-0.4.2/lib/python3.13/site-packages/nitrokey/trussed/__init__.py)
```
