From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 17:37:12 +0000
Message-ID: <574160.c6747005788@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6747005788
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's what I'm not sure I follow in your reasoning here. --no-check-sigs requires trusted user access. It's superior to a simple access to ssh.
> 
> You're comparing `ssh` vs `ssh-ng`, I am comparing `ssh-ng` right now vs `ssh-ng` after this PR. Once we add `--no-check-sigs` it is basically game over, we can't ever remove this anymore, unless like you said someone works in a signing feature in `nixos-rebuild-ng`.

But… can `ssh-ng` be used at all today? You are arguing it's preferable to leave `ssh-ng` unusable in 99% of the usecases. That's ultimately your choice, but OK.

> 
> > Well, the ssh protocol is very different from ssh-ng, it does allow way more things than just --no-check-sigs.
> > Additionally, if we did exactly what you said, this would break people's usecases because you do not need to be trusted user to use ssh in some ways.
> 
> Isn't `ssh` going to be removed from the next Lix? So you're basically going to be breaking users expectations anyway, so I really don't see much of an issue of keeping `ssh` being an alias that tries as much as possible to make `ssh-ng` as `ssh`, maybe showing a warning that this is compatibility mode and some things may not work (and this should show in `nixos-rebuild-ng` output, if not this is a bug).
> 
> But you definitely have more context about Lix than me, so I respect your decision (but you also need to respect my decision here).

I respect your decision, I insist because I truly think there's something you agree with but I am failing to express it. I won't pester you any further.

From our end, `ssh` protocol is broken and dangerous to our users, hence why we are going for deprecation (done in this release) then removal, so we are nudging the users to improve their security posture.

> 
> Again, I definitely need more time to think about this. If you really want to unblock this PR ASAP I would propose adding this as a feature flag (see e.g., `constants.py`) where we could selectively add new flags or introduce a environment variable like `NIX_SSHOPTS`.

I can add such a flag if you are willing to take it.

> 
> Otherwise I would prefer to look back on this once 26.11 is released.

As I personally said, I don't think I'm in a hurry, this means for us in Lix that we cannot land `ssh` removal in HEAD otherwise HEAD users with nixos-rebuild-ng will no longer be able to rebuild their systems at all, but we can wait 3 weeks IMHO.
