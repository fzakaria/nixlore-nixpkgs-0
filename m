From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: move gi-docgen docs automatically
Date: Fri, 04 Dec 2026 21:52:17 +0000
Message-ID: <482888.c7425243291@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888#issuecomment-7425243291
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe https://github.com/NixOS/nixpkgs/pull/482888#pullrequestreview-5737875666 was your nixpkgs-review run and your eog build from https://github.com/NixOS/nixpkgs/pull/482888#issuecomment-6590729517 was accidentally done on a wrong branch/PR? In any case, this PR shouldn't have been merged like that.

Besides the way this breaks glib, I also wonder whether it's generally the correct thing to move directories in `share/doc` that contain some `*devhelp*` thing to `$devdoc`. Maybe for some packages, extra docs in those directories are not even suitable for `$devdoc`. `share/doc/<something>` seems to me like it could be a relatively broad kitchen sink of documentation.

Since I don't have a simple solution in mind for this, I'm in favor of reverting this for now to unbreak glib.

Edit: Revert is happening in https://github.com/NixOS/nixpkgs/pull/597658.
