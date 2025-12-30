From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: certificate-ripper
Date: Tue, 30 Dec 2025 12:24:46 +0000
Message-ID: <475225.c3699197383@nixpkgs.nixlore.dev>
In-Reply-To: <475225@nixpkgs.nixlore.dev>
References: <475225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475225#issuecomment-3699197383
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that hydra will pull the src attribute from the cache and won't rebuild it.

How are you reproducing it? Sorry I should have put more details in. I've been doing something like (given a local checkout of nixpkgs):

```
> export NIXPKGS_CHECKOUT=/some/path/to/nixpkgs
> nix-build --expr 'with import $NIXPKGS_CHECKOUT {config.allowUnfree = true;}; certificate-ripper.src' --substituters ""
# if this is already in the local store it will just return a path
/some/nix/store/source
sudo nix-store --delete /some/nix/store/source
> nix-build --expr 'with import $NIXPKGS_CHECKOUT {config.allowUnfree = true;}; certificate-ripper.src' --substituters "" # this fails
```
