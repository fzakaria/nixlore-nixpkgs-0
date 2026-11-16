From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Mon, 16 Nov 2026 09:56:38 +0000
Message-ID: <570813.c6913178609@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#issuecomment-6913178609
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I think this is now ready for review. The solution is very different to my original PR: I gave up trying to find a way to pass things as a build input rather than a configure flag, and instead just added a `make configure` step in a `preConfigure` hook.

I've verified this works for a regular build and also with an overlay to build Git from a local source checkout rather than a release tarball (`final: prev: { git = prev.git.overrideAttrs { src = final.lib.cleanSource ~/vcs/git; }; })`).

I'm currently building `pkgsCross.aarch64-multiplatform.git` with these changes, which looks like it'll take a little while, but based on the preliminary testing I've done, I'm fairly confident that'll work as desired too.
