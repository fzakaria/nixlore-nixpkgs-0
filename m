From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python!=3.13: new "missing dependencies" error on mulitple packages
Date: Fri, 27 Feb 2026 09:09:04 +0000
Message-ID: <494500.c3971698971@nixpkgs.nixlore.dev>
In-Reply-To: <494500@nixpkgs.nixlore.dev>
References: <494500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494500#issuecomment-3971698971
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the response. I'm am also con-f-use'd, in more than just name.
 
1. I'm aware they claim that, However it doesn't build in nixpkgs, with anything but 3.13. Earlier versions don't build because some of the transitive dependencies in nixpkgs have incompatible versions, e.g. `error: sphinx-9.1.0 not supported for interpreter python3.11` which is unrelated to this PR.
2. Yes, the problem is not that the dependency is actually missing, the problem is that something in the build or import system, be it on nix or python side, causes it to not find the dependency despite it being in the inputs. Except for 3.13 where it just works.
3. That is just an alias for `python313Packages`, no? Also, wdym "isn't needed in the derivation?". It's a build system dependency according to `pyproject.toml`
4. That doesn't explain, why it works fine with 3.13. Anyway, what makes you think it's not finding devpi-server? For me `wheel` and `setuptools_changelog_shortener` was mostly the problem

> devpi-ldap builds on Python 3.12, 3.13, and 3.14. It's failing the dependencies check which you should be able to fix using point 4 above. (Or I can submit a PR for you if you would prefer, just let me know.)

Please do submit a PR.
