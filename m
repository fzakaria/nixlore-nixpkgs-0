From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php85: init at 8.5.2
Date: Sat, 24 Jan 2026 15:47:43 +0000
Message-ID: <481104.c3794843945@nixpkgs.nixlore.dev>
In-Reply-To: <481104@nixpkgs.nixlore.dev>
References: <481104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481104#issuecomment-3794843945
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon 

> Alternatively, you can expose versioned-packages as passthru attrs. Each version-package can reference finalAttrs.finalPackage as a base. These won't get picked up directly by hydra or eval-ci, but they will still be indirectly built and cached if they're a dependency of something else.

Well, this is a new versioned attribute and not used anywhere yet. Also, I disagree with this being acceptable. By this rationale we could kill most Hydra jobs because the packages happen to be built in e.g. VM tests. This isn't helpful at all though when having dedicated jobsets to track regressions after core updates of e.g. glibc.

I honestly think this should be used in exceptional cases at best.

> One approach is to create a by-name package directory for each version. Each version-package then overrides the base package (since it can't reference paths outside its scope).

To me, this still feels like a hack to force-push versioned attributes into something that doesn't really fit, by-name.
Also, isn't overrideAttrs discouraged anyways: https://github.com/NixOS/nixpkgs/pull/421201
