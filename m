From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Thu, 22 Jan 2026 17:46:36 +0000
Message-ID: <482430.c3785805811@nixpkgs.nixlore.dev>
In-Reply-To: <482430@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#issuecomment-3785805811
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's still in `nixos-staging` only at time of writing. So I think the chance that anything relies on it is about 0 yet. 

That being said, I think both `--system` and `--closure` are strictly worse than `store-path`. 
`system` is already a heavily overloaded term. It would make it congruent with `nixos-install` but would have an entirely different meaning compared to `--system` on all of the "new style" cli commands.

`--closure` ~~does not seem to be a thing on `nixos-install` either~~ (edit: hadn't clicked the link, its just not in the man page) and IMO would be equally confusing, as `--flake`, `--file` and `--attr` are deploying closures.

Arguably, `--store-path` would be better, at least more intuitive name, for `nixos-install --system`. As an alias due to backwards compatibility. But that's a different discussion :)

EDIT: `prebuilt-closure` as in #464490 would at least be precise.
