From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `concatMapAttrs` is a bad and slow function
Date: Fri, 05 Jun 2026 19:53:23 +0000
Message-ID: <528515.c4634993374@nixpkgs.nixlore.dev>
In-Reply-To: <528515@nixpkgs.nixlore.dev>
References: <528515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528515#issuecomment-4634993374
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if using something based on [`lib.mergeAttrsList`](https://github.com/NixOS/nixpkgs/blob/fcfb4d2c1c245579fd415206be15147f3778629d/lib/attrsets.nix#L1607) (or a similar technique) would help too?

That avoids some allocations by doing a tree-like merge.
