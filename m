From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Mon, 19 Oct 2026 21:24:19 +0000
Message-ID: <573955.c6277637974@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6277637974
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you have a look into the [workdir-0.99-pre.patch](../blob/master/pkgs/development/compilers/factor-lang/workdir-0.99-pre.patch)? The Factor source tree is immutable under Nix. Right now, the patch just hard codes the `resource:work` path to `/var/lib/factor`.

I'm not sure what I want to do here.  The "work" directory is really just a convenience for "where do I put my first vocabulary". Some other languages might just assume ``cwd`` is the "work" directory wherever you startup the programming language.

For right now, I'm going to experiment with making ``work-directory`` configurable (defaulting to ``resource:work``):

https://github.com/factor/factor/commit/594e5262b78aa56fcb674b77e011aca47dcbf1c2
