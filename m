From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3.pkgs.autodocsumm: mark as broken (conditionally)
Date: Mon, 02 Mar 2026 10:26:15 +0000
Message-ID: <495609.rc2871620009@nixpkgs.nixlore.dev>
In-Reply-To: <495609.rc2871104449@nixpkgs.nixlore.dev>
References: <495609@nixpkgs.nixlore.dev> <495609.rc2871104449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495609#discussion_r2871620009
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix

> Rather than removing the docs, how about adding a `withDocs` and switch it to `false` until the sphinx dependency is repaired?

I'm just not optimistic it will be fixed anytime soon. `autodocsumm` seems barely maintained, and the [`sphinx-toolbox` issue](https://github.com/sphinx-toolbox/sphinx-toolbox/issues/197) seems ignored. If this issue will be fixed, I will be notified by the upstream issues' subscription, and I will simply revert the relevant commits from this PR. If beets will make their docs build with Sphinx 9 in the near future, it will be with different sphinx plugins, which will make the revert non-trivial. I created the following beets issue to make them aware of it:

- https://github.com/beetbox/beets/issues/6406

Also, for reference, adding `pythonRelaxDeps = [ "sphinx" ];` to `autodocsumm` caused import errors.
