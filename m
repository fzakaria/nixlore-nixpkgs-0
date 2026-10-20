From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Tue, 20 Oct 2026 01:25:12 +0000
Message-ID: <543078.c6281137745@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6281137745
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the helpful reviews!

The latest push only touches `nspawn-interactive.nix` to address the two concerns from @Ma27:

1. It replaced `sleep(1)` after `click` with a wait action for "xterm is actually in focus" before proceeding to typing the test command.
2. It makes the test case reuse the current `DISPLAY` in interactive mode instead of starting `Xvfb`. This is so that a developer can actually see the VNC viewer when running interactive without local test modifications.

I plan to merge the series in the next few days unless some new _blocking_ feedback arrives before then. I hope not!😁

(Feel free to merge earlier of course😏.)

---

I also wanted to address this feedback.

> Finally, one general piece of feedback, that I won't enforce on this PR: LLMs sometimes fail to produce appropriate amounts of text for the target audience. For instance, introducing methods in the base-class for things that are supported in both nspawn & qemu is trivial and doesn't need two blocks of explanation.

I requested this wording, length, composition and refined it when it wasn't up to my expectations. If there's something wrong with my writing, it's on me, the author of the writing, not the tool I used.

I agree we should think of the target audience when writing commit messages. One complication with following this advice is - my target audience is multitude. Of course, it must include reviewers, but it also includes any other developer who would stumble on this patch in their archaeological discoveries perhaps 5 years from now. I don't know who they are, and I want to avoid their confusion, so I sometimes err on the side of adding more context.

I know that nixpkgs commit message culture leans to very short commit messages. Sometimes that's well justified (version bumps?), but other times I find myself reading PR descriptions and comments - they often contain more useful context. This is because when I look at a commit message, I usually want to see the "why" addressed, not just "what".

Finally, it's a matter of individual style. I tend to write longer commit messages, and this has been my preference since long before I used LLMs. So I hope there's some room for variation.

That said, point taken.
