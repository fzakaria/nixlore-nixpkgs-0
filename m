From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klayout: 0.30.8 -> 0.30.10
Date: Wed, 12 Aug 2026 10:43:35 +0000
Message-ID: <551803.c5265646726@nixpkgs.nixlore.dev>
In-Reply-To: <551803@nixpkgs.nixlore.dev>
References: <551803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551803#issuecomment-5265646726
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running nixpkgs-review! The two failures (`python313Packages.gdsfactory`, `python313Packages.kfactory`) look pre-existing and unrelated to this klayout bump: they only show up here because both transitively depend on klayout, so bumping it forces their rebuild, surfacing an already-broken constraint on current \`master\` — \`kfactory\` requires \`typer<0.25,>=0.21.1\`, but \`python3Packages.typer\` is currently pinned at \`0.25.1\` (unrelated to this PR; see the typer package history, which shows a 0.25.1 -> 0.26.8 bump that was reverted). Confirmed this isn't caused by the klayout version change itself.
