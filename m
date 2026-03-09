From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.setuptools-rust: Revert "adjust setupHook inclusion condition"
Date: Mon, 09 Mar 2026 13:20:30 +0000
Message-ID: <482866.c4023749442@nixpkgs.nixlore.dev>
In-Reply-To: <482866@nixpkgs.nixlore.dev>
References: <482866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482866#issuecomment-4023749442
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is #476822 or not, but 64214826833482bb3b4fd89b77aabf1248abe33b from this PR seems to worsen the interaction between overrides and splicing:
```
[linus@🌲:~/nixpkgs/master]$ nix-instantiate --eval -E 'with import ./. {}; (python313.override { enableOptimizations = true; }).pythonOnBuildForHost.outPath'
"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12"

[linus@🌲:~/nixpkgs/master]$ nix-instantiate --eval -E 'with import ./. {}; (python313.override { enableOptimizations = true; }).outPath'
"/nix/store/ll6yd15y7cg5p6wb3pz7dzpz24c5knws-python3-3.13.12"

[linus@🌲:~/nixpkgs/master]$ nix-instantiate --eval -E 'with import ./. {}; python313.outPath'
"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12"

[linus@🌲:~/nixpkgs/master]$ git revert 64214826833482bb3b4fd89b77aabf1248abe33b
Auto-merging pkgs/development/interpreters/python/cpython/default.nix
[detached HEAD 98649e80f5af] Revert "python3: let lib.mkScopeWithSplicing do its job"
 1 file changed, 9 insertions(+), 3 deletions(-)

[linus@🌲:~/nixpkgs/master]$ nix-instantiate --eval -E 'with import ./. {}; (python313.override { enableOptimizations = true; }).pythonOnBuildForHost.outPath'
"/nix/store/ll6yd15y7cg5p6wb3pz7dzpz24c5knws-python3-3.13.12"

[linus@🌲:~/nixpkgs/master]$ nix-instantiate --eval -E 'with import ./. {}; (python313.override { enableOptimizations = true; }).outPath'
"/nix/store/ll6yd15y7cg5p6wb3pz7dzpz24c5knws-python3-3.13.12"
```
In the absence of cross, I'd expect `pythonOnBuildForHost` to be the same as the regular python, but here it ends up being the non-overridden one again. This breaks pyproject-nix's venvs when using an overridden python, since the shebangs are different from the expected ones, and don't get fixed.

cc @adisbladis
