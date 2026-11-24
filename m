From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 18:54:34 +0000
Message-ID: <586729.c7141321613@nixpkgs.nixlore.dev>
In-Reply-To: <586729@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#issuecomment-7141321613
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push has

* fallback to RestartUnit et al. in case of UnknownMethod
* same behavior for user units
* we check CanStart/CanStop/CanReload for each unit. Using LoadUnit() instead of GetUnit() here since a new unit in a new generation migh tnot be loaded yet (as evidenced by switchTest).
* for non-breakable cycles: I realized that we can't just match the error since these usually happen when starting units, i.e. after everything got stopped and the daemon was reloaded. I'm falling back to individual StartUnit et al. calls then as systemd appears to not merge jobs into a transaction if one submitted job form one dbus call was invalid, but the next submitted job is valid again, added a testcase for this. I'm happy for suggestions if there's more we can do.

> The nice thing here though is that this is no longer racy for cycles that don't involve jobs from the job queue.

This is the case unless you have units that are so broken that you get a cycle error rather than the cycle being broken by systemd. I think that's a fair tradeoff though.
