From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Mon, 20 Apr 2026 21:46:50 +0000
Message-ID: <501677.c4284493863@nixpkgs.nixlore.dev>
In-Reply-To: <501677@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#issuecomment-4284493863
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on the `deno.librusty_v8` suggestion: that can work when the `rusty_v8` versions line up, but on current `master` they do not.

For the superseding PR, Goose `v1.31.1` still vendors V8 `145.0.0` from its `Cargo.lock`, while current nixpkgs `deno.librusty_v8` is tied to `147.0.0`. Reusing `deno.librusty_v8` there would point Goose at the wrong archive set.

I opened the follow-up here for reference: https://github.com/NixOS/nixpkgs/pull/511735

After rebasing onto current `master`, Goose also already had a package-local `librusty_v8` split in nixpkgs, so I kept that path and updated it for `1.31.1` rather than switching over to `deno.librusty_v8` with a version mismatch.

If Goose and Deno converge on the same `rusty_v8` release again, reusing `deno.librusty_v8` would be worth revisiting.
