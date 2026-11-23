From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Mon, 23 Nov 2026 08:06:36 +0000
Message-ID: <570566.c7095050441@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#issuecomment-7095050441
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I don't think `makeShellWrapper` matters at least. Going through shell wrappers has MASSIVE security flaws due to `$BASH_ENV` variable being trivial LPE (it can load bash code before any sort of auth happens). #570085 should have already made bash wrappers not be a thing.
- we could (in theory) make `makeBinaryWrapper` check `argv0`/`/proc/self/exe` and caps in the effective set to see if `makeBinaryWrapper` should raise caps to ambient. This may be slightly better than status quo, as then only `makeBinaryWrapper` will run in the weaker security context of having ambient caps. Whether that is a good idea, i don't know.
- `argv0` and `/proc/self/exe` being different is an interesting point, but i don't think we can do anything about that. I mean, we could in theory move the overlayfs mount *over the nix store* instead, but that is awful and i really want to avoid that if at all possible.
- iirc for unpriv containers we need 6.14 or newer? Something like that, with 6.18 being the first LTS kernel we could support. That may be a tall ask.
