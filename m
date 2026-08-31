From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: Fix for or-conf
Date: Mon, 31 Aug 2026 20:10:08 +0000
Message-ID: <558488.c5483907247@nixpkgs.nixlore.dev>
In-Reply-To: <558488@nixpkgs.nixlore.dev>
References: <558488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558488#issuecomment-5483907247
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3 \`python313Packages.*\` failures above aren't caused by this PR --
verified directly (\`nix log\`): they're \`python_contrib_check_dependencies\`
failing with \`ModuleNotFoundError: No module named 'pkg_resources'\`
(\`examples/contrib/check_dependencies.py\` imports the now-removed
\`pkg_resources\` from setuptools). That's a pre-existing, unrelated
\`or-tools\` bug -- the exact one already flagged and fixed in #551898, which
this PR doesn't touch (this PR only changes \`gtest\`'s \`package.nix\`).

\`python314Packages.*\`/\`or-tools\` itself show correctly as "marked broken
and skipped" here, since master's \`or-tools\` doesn't have #551898's Python
3.14 fix yet either -- also unrelated to this PR.

For confirmation that both fixes work together cleanly: #551898 now has this
PR's commit rebased on top, and its own \`nixpkgs-review\` (posted there)
shows all 13 packages, including both \`python313Packages.ortools\` and
\`python314Packages.ortools\`, building and testing clean.
