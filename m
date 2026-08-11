From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Tue, 11 Aug 2026 03:42:54 +0000
Message-ID: <550776.c5248724163@nixpkgs.nixlore.dev>
In-Reply-To: <550776@nixpkgs.nixlore.dev>
References: <550776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550776#issuecomment-5248724163
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's missing from the git source?

@NickCao The original v7.0.9 tag couldn't build directly from the git source because it contains a codegen bug due to an outdated submodule. The release tarball bypassed this since upstream bundles pre-generated files in it.

> yeah, thats because there was bug in [codegen](https://github.com/AyuGram/codegen/pull/3)
we should pin it to commit `db3b9891cb0b04ebb7d8c0e71ada3bcc669b910a`, where submodule was updated

I've reverted to using `fetchFromGitHub` and pinned the revision to `db3b9891cb0b04ebb7d8c0e71ada3bcc669b910a` (the commit where the submodule was updated) as suggested by @fractal-l. The build is now working fine.
