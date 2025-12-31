From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 31 Dec 2025 14:13:19 +0000
Message-ID: <473846.c3702279777@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3702279777
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deeper checking of fnlfmt shows that these 2 downloads
- current: https://git.sr.ht/~technomancy/fnlfmt/archive/refs/tags/0.3.2.tar.gz
- with this PR: https://git.sr.ht/~technomancy/fnlfmt/archive/0.3.2.tar.gz

aren't equivalent (hence the modified hash): the archive downloaded with `refs/tags` contains the payload under the path `fnlfmt-refs/tags/0.3.2/` while the other one's payload is under the simple directory `fnlfmt-0.3.2/`. This is why the package needed `sourceRoot = [ "${src.name}/tags/${version}" ];`, so I figured the best to do was to remove `sourceRoot = ...`, update the hash to the correct value of course, and keep my `tag = version;` modification.

Just to be 100% sure, I compared the sha256 hashes of each file inside both archives and they all match.

After this, `fnlfmt` builds and runs fine.

----

@DieracDelta here's an idea: run your script on master branch first, and then on this branch. By diffing both results we can clearly see if this PR broke anything new. Great job by the way !
