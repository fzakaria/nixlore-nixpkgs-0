From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Tue, 06 Oct 2026 22:28:05 +0000
Message-ID: <539560.c6026607501@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-6026607501
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point it would be better to just use a Docker image instead of native nixpkgs to be more secure since we would actually get updates...

If you are willing to run a Docker image on your stable NixOS you could just as well pull a single unstable package to achieve the same effect.

We are trying to support NixOS stable as well as possible, but this PR is not acceptable for backport as outlined by contribution guidelines. And apart from any guidelines, what would be the point of even having a stable branch if maintainers just backported breaking changes.

By pulling Immich from nixos-unstable you are opting-in to these without breaking the promise of a stable package set for the rest of your system. The alternative is to add another package attribute like in #566831, but seems like no one likes that either.

I guess the last option is to try to backport the upstream fix to 2.x. I haven't looked into it, but in case it doesn't apply cleanly we won't be quite sure it works as intended.
