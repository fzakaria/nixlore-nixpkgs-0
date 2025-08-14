From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update maintainer-list.nix
Date: Thu, 14 Aug 2025 18:54:31 +0000
Message-ID: <433704.c3189543737@nixpkgs.nixlore.dev>
In-Reply-To: <433704@nixpkgs.nixlore.dev>
References: <433704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433704#issuecomment-3189543737
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/mattdef/nixpkgs/tree/add-rustrland it looks like you are planning to add a package. The maintainer list update should be part of the same PR in which you add your first package. It would be the first commit on that PR with title `maintainers: add mattdef`, and the change that introduces the package would be the second commit on that PR

You can just update this PR and change the title, there is no need to close and open anew

Also, looking at https://github.com/mattdef/nixpkgs/commit/13d88f9d4db24a49442fe81546a026e7d03e503b, which I assume is the commit you'd add to this PR

- please use `tag` rather than `rev`
- `with lib` is deprecated #208242 
- `mattdef` should be a maintainer in the meta section (again, no `with`). It will build fine as long as the commit adding the maintainer preceeds the package commit
- ideally `hash = ` rather than `sha256 = ` as the hash itself specifies the algorithm
