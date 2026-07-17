From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: create empty cache output
Date: Fri, 17 Jul 2026 11:59:48 +0000
Message-ID: <542640.c5003041473@nixpkgs.nixlore.dev>
In-Reply-To: <542640@nixpkgs.nixlore.dev>
References: <542640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542640#issuecomment-5003041473
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The build-time path is selected with:

```nix
documentation.man.cache.enable = true;
# documentation.man.cache.generateAtRuntime = false; # default
```

The reporter's MR makes exactly that switch by replacing `man.cache.generateAtRuntime = true` with `man.cache.enable = true`; it does not change any `documentation.man.man-db` option itself.

For deterministic regression coverage, I added an `empty_man_db_cache` node to the existing `nixosTests.man`. It provides a valid but empty `documentation.man.man-db.manualPages` directory and checks that the configured build-time cache directory exists. Without the `mkdir`, building that node fails with `man-cache ... failed to produce output path`; with the fix, the full `nix build .#nixosTests.man` passes, including all existing `mandoc` and `man-db` checks.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
