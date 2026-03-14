From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Sat, 14 Mar 2026 14:06:07 +0000
Message-ID: <498801.c4060604609@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4060604609
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Folks, I was trying to think about this issue a little more. IMO in my opinion we are trying to fix the issue in the wrong place, `nixos-rebuild-ng` should only be a script that glues all the necessary things to make a system activation a success, not handle errors from the callers.
> > 
> > IMO, we should revert #463029 and work in `switch-to-activation-ng` instead for it to be resistent to stdout/stderr disconnections, so it doesn't panic if the stdout/stderr suddenly disappear. This way we should avoid those issues in SSH.
> > 
> > At least this is my perspective, what do you think @raboof ?
> 
> I would really like to avoid bringing back the situation where a switch may trigger a failure which then causes the switch to be aborted, leaving the system in a broken (possibly unreachable) state.
> 
> That said, the issues encountered by @r-vdp are surprising and would be good to fix. We did actually consider doing it in `switch-to-activation-ng` before starting on the `nixos-rebuild-ng` changes, but figured this might be nontrivial, because `switch-to-activation-ng` might have child processes which should also have working logging - I mentioned this briefly in https://github.com/NixOS/nixpkgs/issues/462179#issuecomment-3540659802 (which was the condensed result of a longer discussion on Matrix with @ElvishJerricco IIRC).
> 
> I know it's "one more level of indirection", but I do wonder if @r-vdp's proposed solution above would work - having a helper script between the two components, so `nixos-rebuild-ng` can invoke it in a single sudo, having it take care of running `switch-to-activation-ng` properly isolated but exposing its logging.
> 
> I would much rather 'roll forward' than revert #463029. I'll try to make some time to prototype the single-sudo approach.

Sorry, but any of the proposed solutions here seems inelegant and unmaintainable in the long run. Unless we can find a way to have in a maintainable state I would strongly argue to go back to the drawing board and rollback for now.
