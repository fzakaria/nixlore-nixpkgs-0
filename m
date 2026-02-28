From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 16:09:08 +0000
Message-ID: <478109.rc2867604744@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867604744
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1371,248 @@ def switch_root(self) -> None:
> [...]
> +            env={},
> +            timeout=timeout,
> +            stdout=subprocess.PIPE,
> +            text=True,
> +        )
> +        return (cp.returncode, cp.stdout)
> +
> +    def _stream_journal(self) -> None:

This seems to be having a timing issue. After running a shortened variant of the container networking test for a lot of times (trying to get more information about the EBUSY problem) I had one run with

```
test script finished in 2.66s
cleanup
kill NspawnMachine (pid 17)
kill NspawnMachine (pid 21)
kill NspawnMachine (pid 19)
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
c1 # [  930.197624] c1 systemd-logind[208]: New seat seat0.
c1: Error while reading journalctl output: 'NoneType' object has no attribute 'poll'
Exception in thread Thread-2 (_stream_journal):
Traceback (most recent call last):
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/threading.py", line 1044, in _bootstrap_inner
    self.run()
    ~~~~~~~~^^
c2 # [  930.169215] c2 systemd-logind[208]: New seat seat0.
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/threading.py", line 995, in run
    self._target(*self._args, **self._kwargs)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
c2: Error while reading journalctl output: 'NoneType' object has no attribute 'poll'
  File "/nix/store/899lc8q92cy2hwz5q7zsqd0w4iq6fzwi-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 1580, in _stream_journal
    if self.process.poll() is None:
       ^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'poll'
Exception in thread Thread-3 (_stream_journal):
Traceback (most recent call last):
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/threading.py", line 1044, in _bootstrap_inner
    self.run()
    ~~~~~~~~^^
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/threading.py", line 995, in run
    self._target(*self._args, **self._kwargs)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/899lc8q92cy2hwz5q7zsqd0w4iq6fzwi-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 1580, in _stream_journal
    if self.process.poll() is None:
       ^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'poll'
```
