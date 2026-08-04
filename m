From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mkhl.shfmt: do not set default `shfmt` path
Date: Tue, 04 Aug 2026 11:35:28 +0000
Message-ID: <549057.r4853755188@nixpkgs.nixlore.dev>
In-Reply-To: <549057@nixpkgs.nixlore.dev>
References: <549057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549057#pullrequestreview-4853755188
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for opening this PR @TheRobot2105!

@drupol is right, the goal is to fix the `PATH` issue _without_ getting rid of the benefit the `jq`/`sponge` pattern currently provides, which is that it gives a fallback that still _works_ even if the user doesn't have anything in their dev shell.

> It would be really great to, instead of breaking user environments (what this PR is going to do), provide some kind of functions (in passthru) that would not setup the default config.

This is also not ideal, since then it only lets you get one or the other of the two properties we want, but not both at once.

One approach you could take for this PR is something similar to the wrappers I use in #549025. Another approach is that you can put something in `patches` like #549024 does. The nice thing about `mkhl.shfmt` specifically is that it happens to do no minification of the JS, so you _could_ patch the VSIX directly, if you want to take a slightly easier approach than building from source.
