From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 22:54:18 +0000
Message-ID: <461884.c3537026447@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3537026447
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ PATH=/nix/store/rx5lqd7cq6r9i77xv6qm42i9m5dnwq4w-python3-3.13.9-env/bin python3 -c "import subprocess; import sys; print(sys.executable); subprocess.Popen([sys.executable, '-c', 'import pexpect'])"
/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import pexpect
ModuleNotFoundError: No module named 'pexpect'

$ PATH=/nix/store/rx5lqd7cq6r9i77xv6qm42i9m5dnwq4w-python3-3.13.9-env/bin /nix/store/rx5lqd7cq6r9i77xv6qm42i9m5dnwq4w-python3-3.13.9-env/bin/python3 -c "import subprocess; import sys; print(sys.executable); subprocess.Popen([sys.executable, '-c', 'import pexpect'])"
/nix/store/rx5lqd7cq6r9i77xv6qm42i9m5dnwq4w-python3-3.13.9-env/bin/python3
```
And just for posterity... yes, my shell is handling this as expected:
```
$ PATH= python3
fish: Unknown command: python3
fish:
PATH= python3
      ^~~~~~^
```
