From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] link-grammar: 5.10.5 -> 5.13.0
Date: Sat, 09 May 2026 03:51:58 +0000
Message-ID: <517021.c4411334171@nixpkgs.nixlore.dev>
In-Reply-To: <517021@nixpkgs.nixlore.dev>
References: <517021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517021#issuecomment-4411334171
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this turns out to be a hard one... I found and fixed multiple issues regarding darwin. Here is the summary in case someone  (or myself 😂) finds it useful later:

1. The rpath of python modules are set to final output directory which causes the python modules not able to find the newly built link-grammar base libraries. Added a `DYLD_LIBRARY_PATH` to fix.
2. There is a [known problem](https://github.com/opencog/link-grammar/issues/1514) that in macOS multi threading and PCRE2 cannot be both enabled. So I disabled PCRE2 support in darwin which is the old behavior.
3. There seems to be a randomly hitting multithread issue on `x86_64-darwin` with the `multi-dict` test case. I did three runs, there are two failures ([1](https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/25579976371/job/75096364945#step:6:1007), [2](https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/25586396265/job/75115715327#step:6:985)) and one [success](https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/25586132471/job/75114940083#step:6:940). If you look closer that the failure point of the two aren't the same so I highly suspect it's some upstream multithread bug. Therefore I chose to disable checking on this platform. I could theoretically only disable the single offending test case. But that needs patching `Makefile.am` and there is [another issue](https://github.com/opencog/link-grammar/pull/1540) preventing running autoreconf. So I chose to avoid multiple patches here.

Without access to a mac machine this is the best I can do. Although there are potential issues I think this is much better than the status quo, where [linux builds](https://hydra.nixos.org/build/326823838) fail completely and [darwin builds](https://hydra.nixos.org/build/327030722) "succeed" with the python bindings silently failed and omitted.
