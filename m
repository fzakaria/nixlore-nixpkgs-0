From: "FoxxMD" <FoxxMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Wed, 03 Jun 2026 12:18:20 +0000
Message-ID: <519119.c4612215960@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#issuecomment-4612215960
X-GitHub-Login: FoxxMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you made the lock file I'm currently declaring explicitly the committed version

This looks like it can be resolved by following the advice from the linked issue in your comment https://github.com/npm/cli/issues/6301#issuecomment-1587372426

> the root cause here is if there is a valid tree but NO package-lock, there is no integrity for npm to pull from because that is not something that is in the node_modules folder. Integrity is something that is attached to the .tgz file that is unpacked to GET node_modules.

Regenerating `package-lock.json` after deleting `node_modules` does look like it works, all packages have `resolved` and `integrity` fields. But...

I don't want to commit your file, or my generated one, and change the git tag for `0.14.0` since its supposed to be immutable and...

this also bumps a bunch of minor versions and I have a few downstream branches with `package.json` changes that this would cause merge conflict havoc with.

I'd prefer to work this all out (generate new package-lock.json) after branches are merged and I'm ready for `0.14.1` (very soon). Would that be acceptable?
