From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Thu, 01 Jan 2026 02:01:08 +0000
Message-ID: <475582.c3703161169@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3703161169
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's better to retain knownVulnerabilities, but this might be incompatible with nixpkgs-update.

Looks like it is indeed incompatible. https://github.com/nix-community/nixpkgs-update/blob/fa3d076db5878cfd6eb0886862a0db5d64495e71/src/Utils.hs#L251 :(

> I recommend using lib.optionals for knownVulnerabilities and checking if the version of that package is lower than the version of librewolf.

And then doing what? That is, do you want (in pseudo-nix, for this package):
```nix
meta.knownVulnerabilities = lib.optionals (librewolf-bin.version < librewolf.version) [ ... ]
```
or
```nix
meta.knownVulnerabilities = lib.optionals (librewolf-bin.version >= librewolf.version) [ ... ]
```
?

<s>I think both of these options are bad.

The first option would *unmark* this package as vulnerable whenever it is known to be out of date (and likely vulnerable), in the hopes that r-ryantm will see and produce an update that a non-committer can merge.

The second would mark it as vulnerable when it is not known to be out of date, but not if it is.

How perverse!
</s> (Oops, I got this mixed up.)
