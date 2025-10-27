From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.4.8 -> 2.5.0
Date: Mon, 27 Oct 2025 17:27:54 +0000
Message-ID: <453536.r3384663334@nixpkgs.nixlore.dev>
In-Reply-To: <453536@nixpkgs.nixlore.dev>
References: <453536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453536#pullrequestreview-3384663334
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for eliminating `glib`!

I tested again (after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce)):

- [x] `fluidsynth` plays MIDI file from command line
- [x] `scummvm` plays MIDI game music

Since fluidsynth 2.5.0 also works *with* `glib`, you might want to move the glib removal into a separate commit that follows the update commit, so as to produce a cleaner history of your changes.  But I don't consider that a requirement for the pull request.

For me, this is ready to be merged.

**...but not for CI**.  It seems [something unrelated to the pull request got broken on `staging`](https://github.com/NixOS/nixpkgs/pull/455832#issuecomment-3448949142) that luckily [already got fixed](https://github.com/NixOS/nixpkgs/pull/456020).

**Please push the branch again** (with some minor modification, e.g. just `git commit --amend` the top-most commit to give it a new timestamp) to trigger a re-evaluation of CI.  If that doesn't help and CI still complains, you might have to rebase your branch on top of current staging branch to include the fix in your branch.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
