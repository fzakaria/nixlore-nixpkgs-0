From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Sun, 11 Jan 2026 12:26:44 +0000
Message-ID: <478873.c3734488682@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3734488682
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, and the guidelines also state that your commit titles should be included in the title of the pull requests

Where does it say that? I'm only aware of:

"For PRs with multiple commits, the PR title should be a general summary of these commits."

in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/b4262d9cfe384fd40a13954fda8b0a371601b85e/pkgs/README.md#commit-conventions).

Cleanup work and other rather minor changes are commonly left out of the PR title. Nonetheless, I've now added "enable tests" to the title if that helps.

> and the title only states that you want to bring a package that builds flawlessly under `pythonPackages313` to an unstable version. It does not explicitly state that this is due to `pythonPackages314`, nor does it mention the other two changes you are including in the pull request.

I agree that the old prefixing convention is confusing. To explain my rationale: Up until quite recently, the Python commit prefixing instructions stated:

> The current default version of python should be included in commit messages to enable automatic builds by ofborg. For example `python313Packages.numpy: 1.11 -> 1.12` should be used rather than `python3Packages.numpy: 1.11 -> 1.12`.

It seems I missed that this was changed to:

> Commit names of Python libraries must reflect that they are Python libraries (e.g. `python3Packages.numpy: 1.11 -> 1.12` rather than `numpy: 1.11 -> 1.12`). See also [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions).

I've now updated the commit messages and the PR title to start with `python3Packages` instead of `python313Packages`. Since the version update affects all versions and not only Python 3.14, I think it's better to use `python3Packages` instead of just `python314Packages`.
