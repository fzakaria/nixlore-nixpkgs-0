From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 14:36:53 +0000
Message-ID: <574160.c6742725486@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6742725486
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FTR, `ssh` is already more insecure in that regards. Adding `--no-check-sigs` + `ssh-ng://` is strictly equivalent to the `ssh://` usecase except it explicitly require the permission to pass that flag.
> 
> Yes, I understand that pretty much. What I meant is that `ssh` being bad is ok because the expectations for it are (at least I expect) well known, but if people expect that `ssh-ng` does signature checks and we simply disable it (without a way for re-enabling it), this is bad.

I am not sure I follow your rationale on the security yet here.

- `ssh-ng` either ask you to be a trusted user to allow ultimate trust on the store paths you import or to sign them by an existing trusted public key.
- `ssh` allow you to import store paths while being neither of those.

If someone wants to enable signature checks while copying store paths, this means that most of the time they have the means to sign them, which means they built them before and just pointed nixos-rebuild to copy them. At this point, the usefulness of the tool is limited as a glorified nix build + nix copy closure + activation call over SSH.

The alternative is to grow a signing phase in nixos-rebuild, meaning you need access to signing material. Why not. But this is an entire feature of its own to enable signature checks. Does it make sense to block something that is arguably more secure than the status quo for the sake of getting even more security than ever?

That's what I'm not sure I follow in your reasoning here. `--no-check-sigs` **requires** trusted user access. It's superior to a simple access to `ssh`.

> This is why I think we should have a better handling of this situation. Couldn't `lix` instead treat `ssh` protocol as `ssh-ng` + `--no-check-sigs` internally? This would probably be the best way to ensure backwards compatibility, since it needs no changes in downstream projects, including `nixos-rebuild-ng`.

Well, the `ssh` protocol is very different from `ssh-ng`, it does allow way more things than just `--no-check-sigs`.
Additionally, if we did exactly what you said, this would break people's usecases because you do not need to be trusted user to use `ssh` in some ways.

Therefore, to support backward compatibility… we would break what backward compatibility means rigorously for the `ssh` protocol. That looks worse to me.
