From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Tue, 27 Jan 2026 20:23:55 +0000
Message-ID: <476183.c3807366148@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-3807366148
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good work on making `bazel_9` build and preparing for code reuse :+1: I've only had some local drafts for 9 rc versions with less progress.

But right now there's changes to both `bazel_8` (and not only the move to shareable setup) and addition of `bazel_9` which may need extra time to review. Haven't gone through the diffs yet, but first thoughts are that some combination of following may make sense to do
- add `bazel_9` following `bazel_8` setup and keep the duplication just to get it out faster, open multi-version sharing setup as separate PR (some interesting points to consider there is how easy it is to override single version, or if it enables having multiple versions in nixpkgs if there's decision to maintain more/all in nixpkgs or in an overlay, etc)
- make separate PR for each change that can be made independently of addition of `bazel_9` or switch to shareable setup (ideally with individual repro or repro description, or even better making a test in nixpkgs for it where possible)
- check if there's a way to share while still remaining under pkgs/by-name (https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions has something, but need to research a bit more)
- open individual `bazel_8` improvements separately but incorporate right away to addition of `bazel_9` (there's nothing to break for new package, so may save time (note that I can approve PRs but will still need for someone with merge rights to merge, so splitting things up may slow down the progress a bit..), that's of course assuming changes won't need a lot of tweaks, work, discussions etc (also could still be potentially the case that doing them for `bazel_9` first is safe enough))
