From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: doesn't install `gmake` symlink
Date: Mon, 01 Dec 2025 17:45:54 +0000
Message-ID: <466390.c3597989059@nixpkgs.nixlore.dev>
In-Reply-To: <466390@nixpkgs.nixlore.dev>
References: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390#issuecomment-3597989059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already patch CMake a lot to not look in various impure system paths. One option here could be to extend that patch to make it prefer `make` over `gmake`. However it also seems fairly harmless to add a `gmake` symlink to the `gnumake` package, as I expect there maybe BSD‐flavoured projects that use it for disambiguation too. It’s a divergence from upstream, though, so not sure. Unfortunately leaky development shells are a difficult problem to solve in general without removing system paths entirely – it is likely that Make won’t be the only system tool picked up accidentally for non‐trivial builds.
