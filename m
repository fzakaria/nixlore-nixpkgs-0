From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audible-cli: Remove fish completion generation
Date: Mon, 12 Jan 2026 23:10:23 +0000
Message-ID: <478564.c3740918478@nixpkgs.nixlore.dev>
In-Reply-To: <478564@nixpkgs.nixlore.dev>
References: <478564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478564#issuecomment-3740918478
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yea. If you want you can take a look at `zsh` so we can tackle both completions in one PR (you seem to have marked the `zsh-fish` completion file as deprecated so it might be good to switch to the new one). If you don't, that's fine too 👍 Changes look good to me other than that.

The reason I marked it as deprecated is that it is wrong to use the same file for both zsh and fish.
I just copied the zsh specific code from `utils/code_completion/audible-complete-zsh-fish.sh` into `audible-complete-zsh.sh`.
But I also do not want to delete the old `audible-complete-zsh-fish.sh`, as people who use zsh might be using it.

Now that you are saying it does not really work, I'm not sure...
I think it would be reasonable to just disable fish as one change.

As soon as there is a new release of `audible-cli`, I can re-enable fish completion using correct code.
As https://github.com/mkb79/audible-cli/pull/252 is merged, it is already present in the upstream.

I'll take a look at zsh completion a bit later, if that works for you.
But as I've never used zsh myself, I'll need some time.
