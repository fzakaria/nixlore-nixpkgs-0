From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 22 Oct 2026 07:29:05 +0000
Message-ID: <576414.c6335270664@nixpkgs.nixlore.dev>
In-Reply-To: <576414@nixpkgs.nixlore.dev>
References: <576414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576414#issuecomment-6335270664
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the error on my Hydra¹.
The problem seems to be that a file (src/qatlib/autogen.sh) has a license header _above_ the shebang, and this isn't covered by patchShebang in some way.
Adding the /bin/sh shebang via sed in the postPatch of the ceph-src² in an override seems to alleviate the immediate error in my case³.
I hope the build finishes with that change, which'd work as a hotfix (especially since this popped up just before the emudhra CA security issue, so getting a working version of nixpkgs out would be great).
However I would appreciate if the underlying change that lead to this sudden failure could be isolated and maybe we could derive a more general fix from that.

I'm replying via email (related to #574904), so I'm unable to check for any existing/related issues or PRs.

¹: https://hydra.cloud.bsocat.net/build/1272736/nixlog/10
²: https://git.shell.bsocat.net/infra/commit/?h=unstable&id=2b2946068a61062f9adbae458019a54915566b44
³: https://hydra.cloud.bsocat.net/build/1272989/nixlog/2
