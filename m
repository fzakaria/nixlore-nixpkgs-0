From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casacore: fix build with libc++
Date: Sun, 22 Nov 2026 02:37:02 +0000
Message-ID: <591158.c7073016294@nixpkgs.nixlore.dev>
In-Reply-To: <591158@nixpkgs.nixlore.dev>
References: <591158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591158#issuecomment-7073016294
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR on Linux. The directly affected packages build successfully. However, two dependent packages have a separate problem that is not caused by this PR.

nixpkgs-review result:

* Tested on `x86_64-linux` with `nixpkgs-review pr 591158` against the current `master`.
* Built successfully: `casacore` and `casacpp`.
* Failed: `casatools` and `casatasks`, each for Python 3.13 and 3.14.

Cause of the failed builds:

Since September 2, `abseil-cpp` 20260817.0 has been in `master`. This version requires C++20. `casatools` currently still compiles with an older C++ standard, which means that, among others, `std::partial_ordering`, `std::strong_ordering` and `std::weak_ordering` are not available.

`casatasks` only fails because it requires `casatools`.

The problem is independent of this PR. On Hydra, `python313Packages.casatools` for `x86_64-linux` already fails on `master` as well; the last successful build there was in September.

This could be a candidate for a separate PR that raises the C++ standard of `casatools` to C++20. However, I have not checked whether this change alone is sufficient.

In any case, the actual PR fix for `casacore` works fine on Linux.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591158`
Commit: `527f080774b07ddb6012284d3579e016516850a6`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools

  :white_check_mark: 2 packages built:

- casacore
- casacpp

---

python313Packages.casatools
<pre>  File &quot;/nix/store/g2x86s0xhx7vmwbnyw8smakdi3bpm22z-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/g2x86s0xhx7vmwbnyw8smakdi3bpm22z-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py&quot;, line 341, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/g2x86s0xhx7vmwbnyw8smakdi3bpm22z-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/g2x86s0xhx7vmwbnyw8smakdi3bpm22z-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 89, in run
  File &quot;&lt;string&gt;&quot;, line 208, in build_extension
  File &quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;]&#x27; returned non-zero exit status 2.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.casatools
<pre>  File &quot;/nix/store/rgglg6rpwjiirfgrkjg01jx2cgr2p7sc-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/command/build.py&quot;, line 135, in run
    self.run_command(cmd_name)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/rgglg6rpwjiirfgrkjg01jx2cgr2p7sc-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/cmd.py&quot;, line 341, in run_command
    self.distribution.run_command(command)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/rgglg6rpwjiirfgrkjg01jx2cgr2p7sc-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/rgglg6rpwjiirfgrkjg01jx2cgr2p7sc-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 89, in run
  File &quot;&lt;string&gt;&quot;, line 208, in build_extension
  File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 420, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;]&#x27; returned non-zero exit status 2.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Note: This comment was created with the help of a translation tool.
