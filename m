From: "GitMensch" <GitMensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] GnuCOBOL package cleanup
Date: Thu, 19 Feb 2026 12:02:27 +0000
Message-ID: <492075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492075
X-GitHub-Login: GitMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary of changes

* fix license
* no rebuilt of distributed build env, less tools needed
* no ignored missing function declations for clang (we fix this via patch)
* gcc15 with gnu17 instead of gnu11
* parallel NIST tests

## Things done

only did the changes noted above for maintainers (or last changeing person @mrdavidlaing) to handle the nix part;
note:
* if there is no VCS build the related entries may be deleted
* the COBOL test source may be adjusted for no leading spaces - either with explicit -fformat=free or GC 3.2+ auto-recognition or with (older) alias --free
* the sanity check should be done after the install, the rest before
* in case of failing "make check" (currently for darwin) I found no error logs - using `| make check TESTSUITEFLAGS="--recheck --verbose"` would provide those in the build output itself

Note: I've adjusted the cflags setting per linter warnings, even if I like the old format better...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492075
base-commit: 43041e960482ad8b10d7bc4df47c73410b3deff5
