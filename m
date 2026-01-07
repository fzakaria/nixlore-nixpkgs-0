From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.8.3 -> 2.8.4
Date: Wed, 07 Jan 2026 22:01:03 +0000
Message-ID: <438573.c3720986174@nixpkgs.nixlore.dev>
In-Reply-To: <438573@nixpkgs.nixlore.dev>
References: <438573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438573#issuecomment-3720986174
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @husjon,

> Hi @bjornfor, I'm getting a hash mismatch when running nixpkgs-review. Seem like the hash for the nut tarball has changed since your initial commit.

Oh, good catch, thanks!

I'm not sure what happened, I had an old(ish) NUT git repo with the v2.8.4 tag, which I presume would be from around the time I made this PR. I noted the commit it pointed to and did a pull/fetch --tags and the tag didn't change.

The sha256 value shown for the tarball in https://github.com/networkupstools/nut/releases/tag/v2.8.4 matches your `sha256-ATC6gup58Euk80xSSahZQ5d+/ZhO199q7BpRjVo1lPg=`, which is what I'm also getting from Nix now. And the tarball is dated 8th of august, which is before I wrote this PR.

Wait... the Nix expression isn't fetching from github, it fetches https://networkupstools.org/source/2.8/nut-2.8.4.tar.gz. So maybe _that_ changed since august?

Let's accept the new hash, which matches what's published on github.
