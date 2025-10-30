From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 15:54:56 +0000
Message-ID: <457018.c3468733544@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3468733544
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a dependency issue, it's a module issue.

To see what you'd need to apply, review the non-package changes in https://github.com/NixOS/nixpkgs/pull/446389 and any other PRs that have affected the incus module in unstable but not backported to stable. You can apply them to your configuration directly, but you'll need to audit them yourself.

If you're concerned about risk and stability, I only can recommend sticking with the default incus-lts package. It moves slowly, is properly backported, and is the default for a reason. Unfortunately due to incus DB changes you can't downgrade.
