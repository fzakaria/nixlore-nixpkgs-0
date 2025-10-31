From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: avoid passing args around
Date: Fri, 31 Oct 2025 22:25:42 +0000
Message-ID: <457329.r3406381724@nixpkgs.nixlore.dev>
In-Reply-To: <457329@nixpkgs.nixlore.dev>
References: <457329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457329#pullrequestreview-3406381724
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A lot of usage (e.g. in workflows) is logically separating "args for `ci/default.nix`" from "args for the specific attribute" by putting the former before `-A` and the latter after `-A`.

I'm guessing, from the fact those didn't need to be updated, that nix applies `--arg` to _either_ the file or the attribute, depending on which has intersecting functionArgs. Regardless of how the `--arg` args are positioned on the CLI.

However, I wonder if it still makes sense to update the usages anyway, so that someone reading them can tell these args are for the file instead of the attribute?

Either way, this LGTM. Much neater.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
