From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix `failed to change directory` error on startup
Date: Sat, 06 Sep 2025 06:10:37 +0000
Message-ID: <439989.c3261204480@nixpkgs.nixlore.dev>
In-Reply-To: <439989@nixpkgs.nixlore.dev>
References: <439989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439989#issuecomment-3261204480
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the source of the issue: it occurs when building (`bun build`) opencode with bun 1.2.21 (instead of previously 1.2.20). Bun 1.2.21 introduces `--compile-exec-argv` which has to be set to `"--"` to achieve the same behavior as before (see https://bun.sh/blog/bun-v1.2.21#embed-runtime-flags-into-standalone-executables-with-compile-exec-argv). Though, I'm not sure if this is the intended behavior of this flag.
