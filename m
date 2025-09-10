From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: package update restarts all instances
Date: Wed, 10 Sep 2025 14:06:15 +0000
Message-ID: <438214.c3275140269@nixpkgs.nixlore.dev>
In-Reply-To: <438214@nixpkgs.nixlore.dev>
References: <438214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438214#issuecomment-3275140269
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try looking at logs, both in journald and in the instance logs `incus info --show-log growing-longhorn`. I also verified recently that we do test the systemd service in the tests to make sure instances remain up.

It's possible `incus-startup.service` restarting is causing the restarts, but I haven't seen this behavior before. Maybe it changes so rarely that it isn't a problem often.
