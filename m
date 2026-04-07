From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Tue, 07 Apr 2026 23:00:07 +0000
Message-ID: <507676.c4202698385@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4202698385
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you plan to maintain all of this? It's not trivial and not even clear why one would want to reduce these inter-module dependencies, so you can't count on other maintainers to not reintroduce them.

This is somewhat analogous to cross-compilation, unless you enforce it by making builds always fail if cross-compilation is broken, even if you fix a package today, it will break again tomorrow.

I would work on defining exactly which modules are "core" modules and creating a warning or some CI check before making these large treewide changes.
