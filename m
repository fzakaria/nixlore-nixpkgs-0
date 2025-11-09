From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Sun, 09 Nov 2025 21:05:26 +0000
Message-ID: <457313.c3508835677@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3508835677
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah using `pkgs.config` probably makes sense. My only hangup is naming: if it becomes a `pkgs.config` option, it should be clear this is specifically about “fetchers” rather than a global “preferLocalBuild” knob like `--option substitute false`. Something like `pkgs.config.directlyFetchSources` could work.

I’d also be fine leaving this PR as a cleanup and deferring a config-based refactor for a follow-up. Up to @philiptaron whether to expand scope here or keep this PR minimal and let a separate PR explore the config direction.
