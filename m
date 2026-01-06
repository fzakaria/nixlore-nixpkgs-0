From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 06 Jan 2026 20:24:16 +0000
Message-ID: <473846.c3716190207@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3716190207
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay! Vacation is over and I'm back to working $DAYJOB. I should have some time this weekend to finish up the false positive detection and run again. But, I think this is safe to merge as is!

Super weird about fipy (https://github.com/NixOS/nixpkgs/pull/475429 I was the one who changed the hash). My suspicion is that it never built properly with the updated hash (but: I have not verified this yet). srcbot (at the time) didn't catch the broken build because at the time I hadn't implemented building the entire derivation for src changes. In the interest of progress, maybe we can open a build failure issue and proceed with the changes you're proposing here?

logs are the same as yours building on my machine off a recent master b8aae46b543254257f1221efa3f47dd5f5508d4a
```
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
