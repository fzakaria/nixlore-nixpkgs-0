From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 10:52:24 +0000
Message-ID: <433588.c3188011343@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3188011343
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That requires experimental features, so is probably a non-starter for some maintainers.

I don't think this part would matter, because these can be enabled one-off via CLI for that command. `nix --extra-experimental-features nix-command fmt` or so?

> Additionally, (as with most flakes-commands) using `nix fmt` requires copying the current repo to store if the current repo's NAR hash is different (i.e. if the repo has changed, even if the formatter itself hasn't changed).
> 
> On the other hand, you can enter the shell once and continue to use the same formatter without re-evaluating it, regardless of whether your repo is dirty.

Once you know you have to do it, it's fine. But if you don't - you'll have literally no idea and will think this is broken. Copying the repo to the store is a small price to pay for that, I think.

It does have other benefits, too - it actually runs `treefmt`, not only `nixfmt`. This gives us more consistent results in case any other formatters are actually required for the change in question.

Although just replacing `nixfmt` with `treefmt` in these scripts will probably have the same effect. It's much easier to reason that just adding plain `treefmt` to this script as a dependency won't do much. And when maintainers read `treefmt` they hopefully draw the line to `nix-shell` quicker?
