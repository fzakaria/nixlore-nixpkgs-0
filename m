From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 14:17:39 +0000
Message-ID: <574160.c6742287274@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6742287274
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It'd be nice to include this first even before removing support for nix-copy-closure?
> 
> I am not too sure why this check happens, but I imagine if you setup your system correctly `nix copy` will work since you should have the signature trusted. Adding `--no-check-sigs` blindly would reduce the security for those that want to have the signature check.
> 
> > Otherwise, we shall just disable the ssh-ng use case until nix-copy-closure fully dropped?
> 
> No, I think people should use the protocol that are correctly configured for their systems. So use `ssh` if you want the legacy behavior, and `ssh-ng` if you want the new behavior.
> 
> To be clear, I understand the request from Lix that they want to drop the legacy `ssh` protocol and their desire for existing users to not have a bad experience by adding `--no-check-sigs` to `ssh-ng` call. But I think adding `--no-check-sigs` here without thinking in the consequences will be one more flag we will need to keep forever.
> 
> So I need to think more about this particular problem on how we can add the flag without necessarily reducing the security for those that wants the increased security.

FTR, `ssh` is already more insecure in that regards. Adding `--no-check-sigs` + `ssh-ng://` is strictly equivalent to the `ssh://` usecase except it explicitly require the permission to pass that flag.

It's not only about having a better experience, we drop `ssh` *also* because it's insecure and unsalvageable, contrary to common knowledge.
