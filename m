From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Fri, 29 Aug 2025 20:43:06 +0000
Message-ID: <432492.c3238227656@nixpkgs.nixlore.dev>
In-Reply-To: <432492@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#issuecomment-3238227656
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I do need nfs-ganesha after all :)

I updated the Ceph changes to make them optional and also updated to build other Ceph features like the rados_ng recovery backend.

Since I was working on this, I also made two unrelated changes - one is to bump the nfs-ganesha version to the new 7.0 release, and the other is to enable DBus (can be used for runtime management and to collect service metrics). I figured it would be easier to have all three in the same PR, but if you prefer I can open separate PRs for those. They are all self-contained in their own commits.

The build patch for DBus is a bit ugly, but I just could not get cmake to pick up the DBus headers and libs through pkg-config.
