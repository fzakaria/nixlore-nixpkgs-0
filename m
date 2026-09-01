From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Add `useDefaultCache` option to control using cache.nixos.org
Date: Tue, 01 Sep 2026 13:27:14 +0000
Message-ID: <558529.c5494676054@nixpkgs.nixlore.dev>
In-Reply-To: <558529@nixpkgs.nixlore.dev>
References: <558529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558529#issuecomment-5494676054
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, sorry, `mkForce` is what i meant by override. I don't think this is a great solution, because then any other module which sets a substituter also must be elevated to `mkForce`. In a world with many other binary caches (Cachix, Attic, etc.), it seems better to avoid hardcoding default values in list options, no? Or at least provide a small, backwards-compatible option to opt out, as is done in this PR.
