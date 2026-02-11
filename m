From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Wed, 11 Feb 2026 17:11:54 +0000
Message-ID: <485742.c3885789660@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3885789660
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > also that `pname` fallsback to `name` makes it sometimes contain information other than package name.
>
> Would having `pname` default to `lib.getName` be a better solution, then?

`lib.getName` splits on `-` followed by a number, but this causes an issue if the version does not start with a number or the package name contains a number prefixed with a `-`. These are both cases that we have.

> I don't really have an idea of how to nicely handle packages that don't have a sensible version.

Thought some more on this, and I think in most cases we can set `version` to `lib.trivial.version` as this would indicate that it's developed in tree and released as a part of nixpkgs. Where that is not the case, we could probably get away with setting `""`
