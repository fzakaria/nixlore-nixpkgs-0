From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Fri, 02 Jan 2026 17:37:34 +0000
Message-ID: <473846.c3705883542@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3705883542
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having done the latest rebase, I rebuilt the packages for which I had to resolve a conflict:

- bencodetools
- python3Packages.cryptodatahub
- python311Packages.fipy
- python3Packages.biocutils

`python311Packages.fipy` got a hash correction (with no associated version change) in commit 00b3078fbbe6319ceb5d2499678d7379534254d4 and now it fails to build (also fails when building from master).

The 3 other packages still build fine.
```
 nix build .#python311Packages.fipy
error: Cannot build '/nix/store/0alnrgca0drrv5nbsgjrq8nd0a4qs08x-python3.11-fipy-3.4.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/11h0aq63h3jifmjhipc0z0hwasr0gifh-python3.11-fipy-3.4.5
         /nix/store/sqsilai0b18cpa4bq86q5x4g0vvi15m7-python3.11-fipy-3.4.5-dist
       Last 25 log lines:
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > setup.py build flags: ''
       > /build/source/_setup/copy_script.py:34: SyntaxWarning: "is not" with a literal. Did you mean "!="?
       >   while (len(ans) > 0) and ("yes".find(ans.lower()) is not 0) and ("no".find(ans.lower()) is not 0):
       > /build/source/_setup/copy_script.py:34: SyntaxWarning: "is not" with a literal. Did you mean "!="?
       >   while (len(ans) > 0) and ("yes".find(ans.lower()) is not 0) and ("no".find(ans.lower()) is not 0):
       > /build/source/_setup/copy_script.py:34: SyntaxWarning: "is not" with a literal. Did you mean "!="?
       >   while (len(ans) > 0) and ("yes".find(ans.lower()) is not 0) and ("no".find(ans.lower()) is not 0):
       > /build/source/_setup/copy_script.py:34: SyntaxWarning: "is not" with a literal. Did you mean "!="?
       >   while (len(ans) > 0) and ("yes".find(ans.lower()) is not 0) and ("no".find(ans.lower()) is not 0):
       > /build/source/_setup/copy_script.py:37: SyntaxWarning: "is" with a literal. Did you mean "=="?
       >   if ans is '':
       > /build/source/_setup/copy_script.py:40: SyntaxWarning: "is" with a literal. Did you mean "=="?
       >   if ("no".find(ans.lower()) is 0):
       > Traceback (most recent call last):
       >   File "/build/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 18, in <module>
       >     from _setup.release import release
       >   File "/build/source/_setup/release.py", line 8, in <module>
       >     from setuptools.sandbox import run_setup
       > ModuleNotFoundError: No module named 'setuptools.sandbox'
       For full logs, run:
         nix log /nix/store/0alnrgca0drrv5nbsgjrq8nd0a4qs08x-python3.11-fipy-3.4.5.drv
```
@DieracDelta do you confirm this behavior before I open an issue?
