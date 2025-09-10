From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.gruvbox: unstable-2022-04-19 -> 2.0.1
Date: Wed, 10 Sep 2025 21:48:29 +0000
Message-ID: <441723.c3276654914@nixpkgs.nixlore.dev>
In-Reply-To: <441723@nixpkgs.nixlore.dev>
References: <441723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441723#issuecomment-3276654914
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could only figure out how to get the rebase through with a force push, not a nix question, but is that the best way?

Yes, rebasing by-definition involves re-writing git history. Pushing a re-written history overwrites what's on the remote, so a `--force` or `--force-with-lease` is needed.

In https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History they state:

> [!note]
> #### Don’t push your work until you’re happy with it
>
> One of the cardinal rules of Git is that, since so much work is local within your clone, you have a great deal of freedom to rewrite your history locally. However, once you push your work, it is a different story entirely, and you should consider pushed work as final unless you have good reason to change it. In short, you should avoid pushing your work until you’re happy with it and ready to share it with the rest of the world.

Which _is_ true, however is more relevant for long-lived branches that other people are likely to have a copy of. For short-lived branches (like PRs), it is usually expected for force-pushes to happen.

Generally, if a project is asking your to adjust your actual commits (rather than your overall diff), that means they are expecting you to force-push.

> Renamed according to naming conventions as well the title :)

Awesome


> the local `nixpkgs-review` returns an error on `optee-os-vexpress` so not entirely sure if this is an issue as all actions pass

I'll run a nixpkgs-review, it is possible you are hitting local issues or github ratelimits. Especially if you've not setup nixpkgs-review and `gh` to be linked to your github account.
