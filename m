From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Samba4 missing python cryptography
Date: Mon, 01 Jun 2026 08:58:25 +0000
Message-ID: <526619.c4591053229@nixpkgs.nixlore.dev>
In-Reply-To: <526619@nixpkgs.nixlore.dev>
References: <526619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526619#issuecomment-4591053229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@birkb I'm sorry I was so blunt before. I haven't realized that we are talking this whole time about `sambaFull` attribute, and not `samba`. Still though, you need to make that clear in the commit messages. Here's a more positive proposal:

1. Identify the `enable[A-Z]*` feature that makes `samba-tool` executable be distributed by the build of `sambaFull` - do that by playing with the `enable[A-Z]*` flags.
2. Add `python3Packages.cryptography` to `pythonPath` using `lib.optionals` on the condition of that `enable[A-Z]*` flag, and explain that in a comment mentioning it is meant for `samba-tool` executable.
3. Commit that change with: `sambaFull: fix pythonPath of samba-tool`.
4. Add additional `passthru.tests` that check `samba-tool` is functional using:
   - `lib.optionalAttrs` for `passthru.tests`, with the condition of the `enable[A-Z]*` flag you identified in step 1.
   - Use also `lib.getBin finalAttrs.finalPackage` or `lib.getExe' finalAttrs.finalPackage "samba-tool"`.
   - Commit this change with `sambaFull: add tests for samba-tool`.
5. Put the `bin/samba` version check in a separate commit, as that's unrelated to the `sambaFull`/`samba-tool` changes.

@birkb the commit messages are very important to communicate what is the problem and what is the fix to make it easier for reviewers to help with your PR. See also:

- https://github.com/NixOS/nixpkgs/pull/400934
