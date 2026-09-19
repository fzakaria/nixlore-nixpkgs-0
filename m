From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Sat, 19 Sep 2026 23:53:01 +0000
Message-ID: <535029.c5746228838@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5746228838
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shymega No action needed at all — don't add it, don't drop it, change nothing. The PR is already correct as-is: the substitution isn't in the diff, and it shouldn't be. `file.filesystemFileName()` doesn't exist anywhere in v1.26.0's `SecureUtils.cpp` (it was introduced upstream after the release, in the fix for deskflow/deskflow#9764), so there is literally nothing to substitute — adding it would make `--replace-fail` error out on a missing pattern. It only becomes relevant if a future version bump pulls in `filesystemFileName()`, and even then current nixpkgs qtbase has `cxx17_filesystem` enabled, so it likely stays unnecessary. The correct state is what you already have.

One small nit while you're in there: `pugixml` and `python3` appear in both the unconditional and Linux-only `buildInputs` — harmless, but worth deduping.
