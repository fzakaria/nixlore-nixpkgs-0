From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 16:04:52 +0000
Message-ID: <436570.c3220857852@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220857852
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree wrt to `treefmt`, [because it ought to be provided by the nixpkgs-ci shell]

OK, I see that point, though I don't think it's really in opposition -- it's just raising the containedness from "this single script" to "the ambient environment provided by the CI default.nix". Sounds good to me!

> The user shouldn't have to pull 4 different versions of Nix or Lix to run various update scripts, if they already have a working implementation on their system.

Here we do have a real opposition. Claiming a "working implementation" in the face of the real lack of coordination w.r.t. command line interface, default configuration, and more between the projects is just false to facts. And the divergences will continue, _and they should!_. The cited differences between them above are enough for me to want to make either the update script itself or the CI environment remove the non-determinism through providing a consistent copy. It's a false economy to avoid the download.
