From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide: python3Packages fix mismatched hashes
Date: Tue, 16 Dec 2025 17:25:01 +0000
Message-ID: <471221.c3661621108@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3661621108
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a some scripts that iterate through each package in a pkgset, runs 

```
nix-build --expr '
    let
      pkgs = import /home/jrestivo/dev/nixpkgs {};
    in pkgs.$PKG_SET.$PKG_NAME.src
    ' --substituters ""
 ```
  
parses the output to see if there's a hash mismatch, seds the changed hash, and then commits the change. I had another script that compared the output of the head of this branch with 363408f72e48ac11bad96f704929046e83fa6cb2 to confirm that the it did indeed actually fix the expected hash mismatch. In addition to this + nixpkgs-review (not confident that nixpkgs-review will notice the difference since the src drv is cached in my local store), I did a bunch of spot checking.

Let me know if there's a better way to present the changes like individual PRs or PRs grouped in a certain way. Happy to make changes.

There was a bunch of false positives/negatives and edge cases where the scripts failed (really nowhere near perfect).

I'm hoping to clean up these scripts up and push them somewhere. Maybe it would make sense to run them periodically in CI or something? They're also how I found #471233, #471235, #470777...and well a bunch more of the recent PRs here https://github.com/NixOS/nixpkgs/pulls?q=+is%3Apr+author%3ADieracDelta+ 

As a bit of context: the motivation for this was building my system with `fetchedSourceNameDefault = "full";`. I kept running into mismatched hashes and it was getting tedious to upstream each mismatched hash one by one. This was an attempt at automating that process. Going to also ping SFrijters since I think they were running into a similar thing with the fetchedsourcenamedefault setting.
