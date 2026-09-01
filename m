From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headroom-ai, ast-grep-cli: init
Date: Tue, 01 Sep 2026 21:37:27 +0000
Message-ID: <529964.c5500775855@nixpkgs.nixlore.dev>
In-Reply-To: <529964@nixpkgs.nixlore.dev>
References: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964#issuecomment-5500775855
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 — you mentioned here that you might pick up `headroom`. Have you started on it? If not, I'd like to take it, and I'll defer entirely if you're already underway.

For context on where I'd be starting from: I've been running it out-of-tree on NixOS for a while, so I've hit some of the packaging edges already. The one I'd flag for whoever does it is that `patchelf` on the auditwheel-built extension modules needs `--force-rpath` — these wheels bundle their native deps in a sibling `<pkg>.libs` and reach them via `DT_RPATH "$ORIGIN"`, and patchelf's default `DT_RUNPATH` is not equivalent, since RUNPATH isn't inherited by the transitive loads a library performs. Converting them leaves direct imports working while breaking anything one hop down, which surfaces confusingly: scipy imports fine, sklearn dies on libquadmath, shapely on libgeos.

Two notes for whoever picks it up: `headroom-ai` is at 0.37.0 on PyPI now, and the `[all]` extra depends on `ast-grep-cli`, which landed via #549573.

*Disclosure per the Nixpkgs automation/AI policy: this comment was drafted with Claude Code (Claude Opus 5) and reviewed by me before posting.*
