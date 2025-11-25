From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Tue, 25 Nov 2025 04:02:52 +0000
Message-ID: <443046.c3573691520@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3573691520
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated using `80c42444a7613782290df3ab5d2e346805620071` commit from: https://github.com/technowledgy/refactor-tractor/pull/15/commits

Changes:
- `hydraPlatforms` and `badPlatforms` are now also handled;
- variables bound inside `let`s are now considered, avoiding spurious overrides when their names match our heuristic patterns like `platforms`;
- all files with `meta = with lib;` are now processed, even when no `ast-grep` modifications happened;
- `nixpkgs` used for variable resolution is now pulled from the same directory as the target for modification (not from system `<nixpkgs>`).
```
$ git grep 'meta = with lib;' | grep '.nix:' | wc -l
90

$ ./diff_all_meta.sh pre post
== Diffing x86_64-linux ==

== Diffing x86_64-darwin ==

== Diffing aarch64-linux ==

== Diffing aarch64-darwin ==
```
No meta changes detected.
