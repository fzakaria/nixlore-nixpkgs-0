From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: add OBJC_DISABLE_INITIALIZE_FORK_SAFETY for darwin sage-env
Date: Sat, 01 Aug 2026 12:12:12 +0000
Message-ID: <547958.c5151365586@nixpkgs.nixlore.dev>
In-Reply-To: <547958@nixpkgs.nixlore.dev>
References: <547958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547958#issuecomment-5151365586
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for looking at this. Sage-env should indeed be sourced, but `sage-tests.nix` is not the right place to do it. With this fix, the underlying code tested by `ext_rep.py` would still fail when used "in real life".

- In upstream Sage, `sage-env` should be sourced by Sage directly, and indeed if you look at `bin/sage`, you will find a comment like this:

```
#####################################################################
# Source sage-env ($SELF is the name of this "sage" script, so we can just
# append -env to that). We redirect stdout to stderr, which is safer
# for scripts.
#####################################################################
```

followed by sourcing `"${SELF}-env"`; Sage execution should be aborted if this fails.

- In our sage distribution, we replace sage-env by our own file, which is written in `sage-env.nix`. Perhaps we should try to source upstream `sage-env` directly, but it was hard to do so last time I tried. Therefore, my suggestion for fixing this bug is to copy the part of `sage-env` that sets `OBJC_DISABLE_INITIALIZE_FORK_SAFETY` into the script written by `sage-env.nix`.

I apologise for forgetting about the fact that we overwrite sage-env. The reason I forgot is that there is a similarly named script, `sage-env-locations`, which we source, and I confused the two.
