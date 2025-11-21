From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Improve sourcing
Date: Fri, 21 Nov 2025 22:19:53 +0000
Message-ID: <463332.c3564814552@nixpkgs.nixlore.dev>
In-Reply-To: <463332@nixpkgs.nixlore.dev>
References: <463332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463332#issuecomment-3564814552
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think still don't really want to cause a rebuild of the world (or, well, the reasonable chunk of the world that cacert affects) if NSS changes if the actual cacerts haven't changed; that's why the update script is as complicated as it is. Realistically, the update script is only run by maintainers or automation outside the build loop, so it doesn't matter if it takes a bit. We already get enough people bumping cacert for no reason as is. IMO: if we remove this bit, we may as well just point cacert.version to nss_latest.version directly rather than having the indirection via update.sh; nss/latest.nix will also need an update to stop telling people to run the cacert update script.

The other thing is: it probably makes more sense as GitHub longer term; https://hg-edge.mozilla.org/projects/nss/file/tip/readme.md points out the 'first' clone location is github.com/nss-dev/nss.git (with a 'can also be cloned from Mercurial' note); this does, of course, not preclude moving to using https://github.com/nss-dev/nss/raw/refs/tags/NSS_3_118_RTM/lib/ckfw/builtins/certdata.txt as the source of truth rather than hg-web.

Other than that, I don't have a strong opinion on where we pull the data from. I'll defer to @mweinelt. It's probably worth checking with the Mozilla folks whether it's OK to pull files from hg-central than this.
