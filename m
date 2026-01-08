From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: prepare Rust packages for structuredAttrs by putting variables in env
Date: Thu, 08 Jan 2026 21:27:20 +0000
Message-ID: <478053.r3641354138@nixpkgs.nixlore.dev>
In-Reply-To: <478053@nixpkgs.nixlore.dev>
References: <478053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478053#pullrequestreview-3641354138
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> prepare for structuredAttrs by putting variables in env

Note:[^1] `env` essentially "turns off" structured attrs for its attributes by saying "this is an environment variable"; since environment variables can only be plain strings, they cannot represent structured data.

Use `env` when the variable should be an environment variable, exported to subprocesses. In other cases, avoid it to benefit from properly structured bash variables (arrays, associative arrays) and/or JSON serialization.

You can also use it as a hack, to make specific variables consistent regardless of whether structuredAttrs is enabled.

[^1]: Mostly for anyone who comes along and misinterprets the motivation of this PR

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
