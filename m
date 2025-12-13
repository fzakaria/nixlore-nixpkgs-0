From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Improve sourcing
Date: Sat, 13 Dec 2025 15:38:18 +0000
Message-ID: <463332.c3649549755@nixpkgs.nixlore.dev>
In-Reply-To: <463332@nixpkgs.nixlore.dev>
References: <463332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463332#issuecomment-3649549755
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think still don't really want to cause a rebuild of the world (or, well, the reasonable chunk of the world that cacert affects) if NSS changes if the actual cacerts haven't changed; that's why the update script is as complicated as it is.

Sounds reasonable, and I briefly checked how often the certs get updated, and indeed it's only every couple NSS releases. I'm now leaving this as it was :)
 
> The other thing is: it probably makes more sense as GitHub longer term; https://hg-edge.mozilla.org/projects/nss/file/tip/readme.md points out the 'first' clone location is github.com/nss-dev/nss.git (with a 'can also be cloned from Mercurial' note); this does, of course, not preclude moving to using https://github.com/nss-dev/nss/raw/refs/tags/NSS_3_118_RTM/lib/ckfw/builtins/certdata.txt as the source of truth rather than hg-web.

It appears that GitHub is really just a mirror. For something this important I'd prefer not having additional parties inbetween and instead get the source as directly as possible. If they'd move development to GitHub I would agree, but so far it appears like a second-class citizen, they [don't accept GitHub PRs](https://github.com/nss-dev/nss/blob/master/.github/workflows/close-pr.yml).
