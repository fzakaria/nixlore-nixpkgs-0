From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Sun, 01 Feb 2026 15:18:58 +0000
Message-ID: <485846.r3735832568@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#pullrequestreview-3735832568
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks great! A couple of minor things:

One issue (which is mostly pre-existing, but made a bit worse here): `nodejs` is v24 on master (and v24 is used by `actions/github-script`). But `nodejs` is v22 on stable, and the `@types/node` version added in this PR is v22 as well. I think pinning to v24 would be prudent, given that's what is used by `actions/github-script`.

In addition to the suggestions below, there's one more place to pin `nodejs` to 24 in: `ci/github-script/shell.nix` (which is untouched by this PR).

Also in `ci/github-script/shell.nix`, it would also be nice to add `(pkgs.callPackage ./. { }).passthru.driver` to `packages`, so `typecheck-ci-scripts` can be run directly from the shell without extra nix-shell/nix-build invocations. (The documentation could then be updated accordingly.)

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
