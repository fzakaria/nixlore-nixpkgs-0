From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php85: init at 8.5.2
Date: Sat, 24 Jan 2026 14:01:43 +0000
Message-ID: <481104.c3794697183@nixpkgs.nixlore.dev>
In-Reply-To: <481104@nixpkgs.nixlore.dev>
References: <481104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481104#issuecomment-3794697183
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @NixOS/nixpkgs-ci is there a way to reasonably add versioned attributes into `by-name` now given that this is what the CI wants from us?

Without looking at the specifics of this PR, yes this is possible.

One approach is to create a by-name package directory for each version. Each version-package then overrides the base package (since it can't reference paths outside its scope).

Alternatively, you can expose versioned-packages as passthru attrs. Each version-package can reference `finalAttrs.finalPackage` as a base. These won't get picked up directly by hydra or eval-ci, but they will still be indirectly built and cached if they're a dependency of something else.
