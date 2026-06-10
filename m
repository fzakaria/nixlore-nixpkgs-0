From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 14:01:09 +0000
Message-ID: <530106.c4671052576@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4671052576
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be a dumb idea, but wouldn't a pkexec -> run0 alias option make sense for compatibility?

Similar considerations as in https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2594709500 apply.
I am developing such a shim for `sudo`, `pkexec` would be much the same - but i strongly believe we should not silently shim users security-critical tools in production. Any such alias/shim must be opt-in.

The solution done in the run0 PR was to provide a dumb shim that loudly errors out if any CLI flags are used, avoiding confusing issues from having such an alias. While i still dislike it, i would be willing to accept a shim that supports only "bare" `pkexec`.
